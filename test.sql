{
    "tables": {
        "work_day": [
            {
                "uuid_work_day": "f4845d9d-9072-452e-8f1b-d84d81eacdfb",
                "date_work_day": "2026-06-06",
                "created_at": "2026-06-06T16:56:58",
                "updated_at": "2026-06-06T16:56:58",
                "is_synced": false,
                "id_site": 1
            }
        ],
        "pointing": [
            {
                "uuid_pointing": "26b1b33d-daee-414d-9fdf-1c74a09c43fc",
                "time_pointing": "19:56:00",
                "is_entry": 1,
                "created_at": "2026-06-06T16:56:58",
                "updated_at": "2026-06-06T16:56:58",
                "is_synced": false,
                "id_person": 1,
                "uuid_work_day": "f4845d9d-9072-452e-8f1b-d84d81eacdfb"
            }
        ],
        "task_execution": [],
        "species_stock": [
            {
                "uuid_species_stock": "4445a191-6bfc-4a9f-9779-3d951768129c",
                "date_stock": "2026-06-06",
                "quantity": 1000,
                "is_in": true,
                "created_at": "2026-06-06T16:57:00",
                "updated_at": "2026-06-06T16:57:00",
                "is_synced": false,
                "id_site": 1,
                "id_species": 1
            },
            {
                "uuid_species_stock": "80d58069-14eb-4cc6-9eb7-93abddfb3268",
                "date_stock": "2026-06-06",
                "quantity": 120,
                "is_in": false,
                "created_at": "2026-06-06T16:58:18",
                "updated_at": "2026-06-06T16:58:18",
                "is_synced": false,
                "id_site": 1,
                "id_species": 1
            }
        ],
        "plot": [
            {
                "uuid_plot": "2ac810fd-2dd5-431a-853a-b2075824d776",
                "name": "Parcelle1",
                "width": 1,
                "length": 10,
                "created_at": "2026-06-06T16:57:46",
                "updated_at": "2026-06-06T16:57:46",
                "is_synced": false,
                "id_site": 1
            }
        ],
        "plot_capacity": [
            {
                "uuid_plot_capacity": "20d84ca3-a0c2-427e-b949-d6f4d4917182",
                "quantity": 120,
                "is_active": true,
                "created_at": "2026-06-06T16:57:59",
                "updated_at": "2026-06-06T16:57:59",
                "is_synced": false,
                "id_pot": 1,
                "uuid_plot": "2ac810fd-2dd5-431a-853a-b2075824d776"
            }
        ],
        "plotting": [
            {
                "uuid_plotting": "c5bc8c7d-69d5-4160-a9b1-9acee2ca35fc",
                "date_plotting": "2026-06-06",
                "quantity": 120,
                "ranking": 1,
                "is_active": true,
                "created_at": "2026-06-06T16:58:14",
                "updated_at": "2026-06-06T16:58:14",
                "is_synced": false,
                "uuid_plot": "2ac810fd-2dd5-431a-853a-b2075824d776",
                "id_species": 1
            }
        ],
        "germination": [
            {
                "uuid_germination": "de043c1e-7ac6-4c6f-8a19-1f5a3746c71a",
                "date_germination": "2026-06-06",
                "quantity": 20,
                "is_end": false,
                "created_at": "2026-06-06T16:58:28",
                "updated_at": "2026-06-06T16:58:28",
                "is_synced": false,
                "uuid_plotting": "c5bc8c7d-69d5-4160-a9b1-9acee2ca35fc"
            }
        ],
        "plant_death": [
            {
                "uuid_plant_death": "e824a1bc-5710-476c-85ed-abf750f39670",
                "date_plant_death": "2026-06-06",
                "quantity": 5,
                "created_at": "2026-06-06T16:58:41",
                "updated_at": "2026-06-06T16:58:41",
                "is_synced": false,
                "uuid_plotting": "c5bc8c7d-69d5-4160-a9b1-9acee2ca35fc"
            }
        ],
        "nursery_incident": [
            {
                "uuid_nursery_incident": "28d00e51-08d4-40ed-99b3-f5fe265482e4",
                "datetime_incident": "2026-06-06T19:58:46",
                "description": "Plusieurs espèces sont défectueux pour la plantation dans la forêt",
                "image": null,
                "created_at": "2026-06-06T16:59:22",
                "updated_at": "2026-06-06T16:59:22",
                "is_synced": false,
                "id_site": 1,
                "id_user": 9,
                "id_severity": 3,
                "id_nursery_type_incident": 3
            }
        ],
        "nursery_observation": [
            {
                "uuid_nursery_observation": "1dc139b1-aa61-43a8-8947-c959ae8d1adc",
                "datetime_observation": "2026-06-06T19:59:26",
                "description": "Plusieurs plantes ont des feuilles jaunes.",
                "image": null,
                "created_at": "2026-06-06T16:59:57",
                "updated_at": "2026-06-06T16:59:57",
                "is_synced": false,
                "id_site": 1,
                "id_user": 9,
                "id_nursery_type_observation": 4
            }
        ]
    }
}