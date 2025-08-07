// generate_data.js (Defensive Version)

const fs = require('fs');
const path = require('path');
const Papa = require('papaparse');

console.log('--- Starting Defensive Data Generation ---');

// --- CONFIGURATION ---
const CSV_DIR = './'; // Assumes CSV files are in the same directory as the script.
const ADDON_OUTPUT_DIR = './Gadgetzan2Gilneas';
const LUA_OUTPUT_FILE = path.join(ADDON_OUTPUT_DIR, 'Data.lua');

const FILES = {
    nodes: path.join(CSV_DIR, 'Nodes.csv'),
    routes: path.join(CSV_DIR, 'Routes.csv'),
};

// --- HELPER FUNCTIONS ---

function parseCsv(filePath) {
    console.log(`[INFO] Reading ${filePath}...`);
    if (!fs.existsSync(filePath)) {
        console.error(`[FATAL ERROR] File not found: ${filePath}. Script stopped.`);
        process.exit(1);
    }
    const fileContent = fs.readFileSync(filePath, 'utf8');
    return new Promise((resolve) => {
        Papa.parse(fileContent, {
            header: true,
            skipEmptyLines: true,
            complete: (results) => {
                console.log(`  [OK] Parsed ${results.data.length} rows from ${path.basename(filePath)}.`);
                resolve(results.data);
            },
        });
    });
}

function generateNodesLua(nodes) {
    let luaString = 'G2G_Data.Nodes = {\n';
    for (const id in nodes) {
        const node = nodes[id];
        const safeName = (node.name || `Unnamed Node (${id})`).replace(/'/g, "\\'");
        luaString += `    ['${id}'] = { name = '${safeName}', continentID = ${node.continentID}, x = ${node.x}, y = ${node.y} },\n`;
    }
    luaString += '}\n';
    return luaString;
}

function generateAdjacencyLua(adjacency) {
    let luaString = 'G2G_Data.Adjacency = {\n';
    for (const startNodeId in adjacency) {
        const connections = adjacency[startNodeId];
        if (connections.length > 0) {
            luaString += `    ['${startNodeId}'] = {\n`;
            connections.forEach(conn => {
                luaString += `        { target = '${conn.target}', type = "${conn.type}", cost = ${conn.cost} },\n`;
            });
            luaString += '    },\n';
        }
    }
    luaString += '}\n';
    return luaString;
}

// --- MAIN EXECUTION ---

async function main() {
    try {
        const [nodesData, routesData] = await Promise.all([
            parseCsv(FILES.nodes),
            parseCsv(FILES.routes),
        ]);

        const finalNodes = {};
        const finalAdjacency = {};

        // 1. First Pass: Initialize all possible nodes from BOTH files to prevent errors.
        nodesData.forEach(node => {
            const id = node.NodeID;
            if (id) {
                finalNodes[id] = {}; // Create an empty entry
                finalAdjacency[id] = [];
            }
        });
        routesData.forEach(route => {
            const startId = route.NodeID;
            const endId = route.DestinationID;
            if (startId && !finalNodes[startId]) {
                finalNodes[startId] = {};
                finalAdjacency[startId] = [];
                 console.warn(`[INFO] Discovered new node '${startId}' from Routes.csv.`);
            }
            if (endId && !finalNodes[endId]) {
                finalNodes[endId] = {};
                finalAdjacency[endId] = [];
                console.warn(`[INFO] Discovered new node '${endId}' from Routes.csv.`);
            }
        });
        console.log('[OK] Initialized all known node IDs.');

        // 2. Second Pass: Populate node details from Nodes.csv
        nodesData.forEach(node => {
            const id = node.NodeID;
            if (!id) {
                console.warn(`⚠️ Skipping row in Nodes.csv due to missing NodeID:`, node);
                return;
            }
            finalNodes[id] = {
                name: node.NodeName,
                // Using 0 as a placeholder since we are ignoring Map.csv
                continentID: 0,
                x: parseFloat(node.CoordX) || 0,
                y: parseFloat(node.CoordY) || 0,
            };
        });
        console.log('[OK] Populated node details.');

        // 3. Third Pass: Populate connections from Routes.csv
        routesData.forEach(route => {
            const startId = route.NodeID;
            const endId = route.DestinationID;

            // DEFENSIVE CHECK: Ensure both nodes exist before creating a route.
            if (finalNodes[startId] && finalNodes[endId]) {
                const cost = (parseInt(route.PassiveTime_Secs) || 0) + (parseInt(route.ActiveTime_Secs) || 0);
                finalAdjacency[startId].push({
                    target: endId,
                    type: route.Method || 'UNKNOWN',
                    cost: cost > 0 ? cost : 1, // Default cost to 1 if 0 or invalid
                });
            } else {
                console.warn(`⚠️ Skipping route. One or more nodes do not exist in the final list. Start: ${startId}, End: ${endId}`);
            }
        });
        console.log('[OK] Processed connections.');

        // 4. Generate and Write the Lua File
        let luaFileContent = `-- Gadgetzan2Gilneas Data File (Defensive Version)\n`;
        luaFileContent += `-- Auto-generated on: ${new Date().toUTCString()}\n\n`;
        luaFileContent += `G2G_Data = G2G_Data or {}\n\n`;
        luaFileContent += generateNodesLua(finalNodes);
        luaFileContent += '\n';
        luaFileContent += generateAdjacencyLua(finalAdjacency);

        if (!fs.existsSync(ADDON_OUTPUT_DIR)) {
            fs.mkdirSync(ADDON_OUTPUT_DIR);
        }
        fs.writeFileSync(LUA_OUTPUT_FILE, luaFileContent);

        console.log(`\n✅ Success!`);
        console.log(`Generated new data file at: ${LUA_OUTPUT_FILE}`);

    } catch (error) {
        console.error('\n❌ An error occurred during data generation:');
        console.error(error);
    }
}

main();