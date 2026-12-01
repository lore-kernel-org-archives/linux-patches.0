Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796151479;
	b=VMNOnKD0TrYAwq3wWM2ZoQMWGRvZZWAtWlwF9DRTFH/hmwBpmHRGvE7202qIrZcZAYOc
	 /XuU6KBv7G3W2yJmmWtzmdfaZXF0Lhe5ERFxLT0bjuRYO/7Jhfs5CU6OURmxOvvrPScgm
	 vCt7pTGuXjghAK846hns7MZpxrExOfQg5J+j/f2I0C5fw2ae+9tkWFa1hvR1Ll4qWl2Pi
	 D/hPqN5RXuW+wxmgZuJDQredbfZ/NP3qzhz4uQes0tXLFKLBfPMH6evp/ii6xCloDXRlX
	 57l9STxSdDtESaHSfd44+jDWgLxlOuFG3e5m47RFObHsbLMeIlmA5YuK01qpKlr+d9w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796151479;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=GbQJ3XtPZsneZYYktcnddxZXI+uN6ZFex4aqdrGV+cw=;
	b=JFUv/wLFgHugEATqlCuGCEQK+dQNHxRxbXMnyiSU/06TISq3TirC0p9PsMW+mr1VzFHV
	 Z2P7orXgVo22A5ma4T9YF7VOAfxjRBBHn4Q91Zv9OkWvco4W/pwUxzu9/4fikLO9ACoH6
	 OxrfXxExfpwyMD3u51PIFNo2jxzOxb/VvLCrifbslUttySQdIK/N3qfOoPyTCM5zM73hu
	 WumNGe9PIrLRRtI93XUybUszQOqOq5eP61+fA7H+p2llh1fCOboDQpdsNHK4kmOO3WUnX
	 pEQC2eDhL1565OiYnkCwhiw3ZYhKCUrn4pqWlq/reugnUaMj0YEoYBUDiRkBz86uFxg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=4WMro4qE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.11
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013011.outbound.protection.outlook.com [40.107.201.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6BA2606A329;
	Tue,  1 Dec 2026 18:57:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6BA2606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=4WMro4qE
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CN5Mfixff6/AGa28hEUsPVWTWVHTQOkF6Ehr3oXr0vrU5kQwzgmetwKR3N+351ymYuZ1wCLR0Y/a71rpJwcq9gavuk3GcEAgJO3SDoBBLOjRgW0qOoXv+LUKwECo6pNKrOwVnnYMQb6+q8+PWEg/D+eLlfBS44sGnngaeId1t1pFSIX6LB9vfxqZhbOMYQXDfx5tIRix/pZ4V/VsdoC6kji4hyU1Dv5LMu+yESdArqITN1kjd2oqNb55+GoQVVJ9JJeQgARhcFiKjZ9zPBOPtFstuey0LBy8mdtPzbACBdV2Iu6IffFEd2lVVuTLwc6y13J/+HD7QgYTU8Rp29qY3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GbQJ3XtPZsneZYYktcnddxZXI+uN6ZFex4aqdrGV+cw=;
 b=rguQC0hBG+YDlA3n3545m8q2zbfrLrrmoFmwvCVj7bHTK2qhp7YvvDd261f9BYrFDUV6lgrLRiNM9/TK6VrtW9uv1vq3aRpR4whZIFnx9GWOR9aUQ9k3JXdOu8lLkqR1ZKSJNOE9SAKRvRv9ePgl2Jm75f5lzpBF1u9HJAKC7yRicMJp4MVkM2AL+4C1WazbvIDoUk+ZH0PbX7QGjFCSMnfovpiV0Q6bfLcBElxdsiphL63raEtwMraXGehmbFaUkqmiCyn0/OTpXkjjGSf0PqF0Ynd7e06lQDJC+v1w0EU78kcJ0J8i7GGRMiJVZV0j/UMuslxAm/qwVRYK4pATig==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GbQJ3XtPZsneZYYktcnddxZXI+uN6ZFex4aqdrGV+cw=;
 b=4WMro4qE7403q2axLdCuBTUN4lc/SCJOCbIkVhn1st1MTkq+/1DaQEaue+I9CXbuQ8xP4deftvKBcVhkVe7eglsV9suKXib9vrocovCJZMMBY7B8ILIEG8VJig8PKE4moitZM2nTg5cMGh+lW8AorHWIeFl7QgVUouPNzJ9W1GA=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SN7PR12MB8131.namprd12.prod.outlook.com (2603:10b6:806:32d::12)
 by MW4PR12MB6952.namprd12.prod.outlook.com (2603:10b6:303:207::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 18:57:44 +0000
Received: from SN7PR12MB8131.namprd12.prod.outlook.com
 ([fe80::c2dd:62c5:67fe:aa46]) by SN7PR12MB8131.namprd12.prod.outlook.com
 ([fe80::c2dd:62c5:67fe:aa46%6]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 18:57:44 +0000
Message-ID: <76b18f8b-2f72-486c-b770-0e7d206ca031@amd.com>
Date: Tue, 1 Dec 2026 12:57:38 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH tsm 4/4] attestation: Move AMD SEV Guest tsm_report driver
To: Jason Gunthorpe <jgg@nvidia.com>
Cc: Borislav Petkov <bp@alien8.de>, Michael Roth <michael.roth@amd.com>,
 Alexey Kardashevskiy <aik@amd.com>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Dave Hansen <dave.hansen@linux.intel.com>,
 "H. Peter Anvin" <hpa@zytor.com>, Kiryl Shutsemau <kas@kernel.org>,
 kvm@vger.kernel.org, linux-coco@lists.linux.dev, linux-doc@vger.kernel.org,
 linux-kselftest@vger.kernel.org, Lukas Wunner <lukas@wunner.de>,
 Ingo Molnar <mingo@redhat.com>, Randy Dunlap <rdunlap@infradead.org>,
 Rick Edgecombe <rick.p.edgecombe@intel.com>, Shuah Khan <shuah@kernel.org>,
 Shuah Khan <skhan@linuxfoundation.org>, Thomas Gleixner <tglx@kernel.org>,
 x86@kernel.org, Jiri Pirko <jiri@resnulli.us>, patches@lists.linux.dev,
 Yeoreum Yun <yeoreum.yun@arm.com>
References: <0-v1-56c8df81fd64+16c-att_start_jgg@nvidia.com>
 <4-v1-56c8df81fd64+16c-att_start_jgg@nvidia.com>
 <20261201030553.GIaw45kbbzhKzVJ1gr@fat_crate.local>
 <20261201130704.GE114472@nvidia.com>
 <b319c17c-e439-4eb5-a3ba-caef5f7b5c04@amd.com>
 <20261201162018.GF114472@nvidia.com>
 <cf199d40-69c8-4c73-9e6b-26c507b8fe9d@amd.com>
 <20261201171102.GH114472@nvidia.com>
 <0a43b342-fd9f-4f04-8fd7-45e52a4e681d@amd.com>
 <20261201175305.GI114472@nvidia.com>
Content-Language: en-US
From: Tom Lendacky <thomas.lendacky@amd.com>
Autocrypt: addr=thomas.lendacky@amd.com; keydata=
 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
 WiyqywZI5g==
In-Reply-To: <20261201175305.GI114472@nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: CH2PR04CA0017.namprd04.prod.outlook.com
 (2603:10b6:610:52::27) To SN7PR12MB8131.namprd12.prod.outlook.com
 (2603:10b6:806:32d::12)
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN7PR12MB8131:EE_|MW4PR12MB6952:EE_
X-MS-Office365-Filtering-Correlation-Id: b001df39-0218-4365-ac25-08df4fdcfb4f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|7416014|376014|56012099006|10067099003|261026121527099003|261028144727099003|261022115727099003|261102123227099003|261021121427099003|261026140227099003|261022105027099003|261009223027099003|22082099003|18002099003|4143699003|5023799004|11063799006;
X-Microsoft-Antispam-Message-Info:
	o35XsYNc1RgvP8aNnT/vDHG0ZtLlrHYy+L2iBmYLKgOo3vi2FDKPrU59oYow5Y5UpT5aZN1T6nlG2UTMHcS8yXCq6udPtId3bk5nAoeXKN3hT3B8R0YOaj0sWfeLJiLH6CfwIOVrGwNyChALUZTxGgWQDv05/pZl4pmjYE2OPhjc9+tboVpbX5kHBJOndaV11cXDg176Fu4ngMC35hPEBGyV9Ll7Aq0I2TaRKRIG2+D/KK3upSEBo1/EC6++s/SyLsDsKwgyd9i5d0R+Zf5V0ARCV5Q4d0+JPYIuajnZMh77u9yFbX/3KyNwYtU6gBQFHThu2tIZtkH/KVrCttwc64nHJYfFGNq3eNNrBIbx50NdJLnHnVfp06P1X94SmW6La+VoV+MrfApa2CdQEuLhi/EGXoso4a+dxMQzJIQryyxuNUHRKW7nL606ZRs/VMgFglg/MMLDwWVJ6JzVqJcTglv63H3YwgrZJohisx+yrHKuOqI/cO9+zZ29k62P8Wgdbhox5sCHWqMceBS1rhSowCRCAKbxsElg+4AAdzA3PGffOwkZ1Iv87GH6Rbh+zsK+AQ1h8m005xEsYJrGh5HX67NGPz6biz9l+QrBqN9xtyQ8PCvPNhAudLLdXDbhL//g2jDKM8tZXf1VIOU/joZ0nJpa8SgHTF+VtesrTH7au+A=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN7PR12MB8131.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(7416014)(376014)(56012099006)(10067099003)(261026121527099003)(261028144727099003)(261022115727099003)(261102123227099003)(261021121427099003)(261026140227099003)(261022105027099003)(261009223027099003)(22082099003)(18002099003)(4143699003)(5023799004)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?cUxKbGI0b3U1SHB2QUxxVHJLbkFJQnNEbktGeE9uUFlFNE9jNEFMWTFFL3kw?=
 =?utf-8?B?eXVUbUUvL2VsbUdIZXlXbEc5TGNrbmo4U2hhQTVTSUNlc0phd3JGNXUvenli?=
 =?utf-8?B?c2VKalVwb0xKQzFFRlVFMXVEVGRhTkRNWXlqSjdEcElpWEZKR2ZxdGE1UXpa?=
 =?utf-8?B?Y2IvbG8wbmZIQ1F6MFBqK2Frd1R0dzNBMjFZR0Z1c2RnbWNWTU5LWTE3TjFD?=
 =?utf-8?B?U3A2WTZaSndFRFZGNDdJY2dXWmFJc1hNVjlua1J5QU5hYUQ0NVJGZHJaRFNh?=
 =?utf-8?B?ZHJicjFQR2xtdmVVYklxcUFlbExTNTlKQ1FYN24xVWsxK3RJYk51WEFBRmVt?=
 =?utf-8?B?Z0FGQVB1eEVUaEhER0xvcFlaMVQweng5WnluUVhLNzRDRHpjYkJnT09vMXVZ?=
 =?utf-8?B?c1NiQnhLZm9ISkxEek4zZTRMYzkrWmpMZVBTUTVpSGJrTUc4L3RBSUhtTzZ1?=
 =?utf-8?B?Um4ydzJiMFZxQWUxM0hOdDVvN0NZY0NVRytCUGtSU1VKZW96T21qdXVsMWs5?=
 =?utf-8?B?TzgzOG9hUVRsbVh2UWJpUmRveVgxRkI4bVgwRUJMdTFmRnNHSy9BamVSeUFq?=
 =?utf-8?B?Z1VuYkVHbmI4emJSWE9EeHJPTEpkMEh1Z1Q5VHBRUUNXdm5CNjROVTg5a1Av?=
 =?utf-8?B?NU5IZ2dKd00vekNOTjRzR0k2REZPVzVCWXp0T2JzN3N0cVVkQlQzK2RxZHRP?=
 =?utf-8?B?VDdqd2pXTmZ4VnFJTzN0czBJd0FDek04K1N0c2FLS0dEWnA5ZFVSZ3F1YW5x?=
 =?utf-8?B?NHd4VzlXcnZqaHlyVnVSTzJ2RER4VmE0S2s4bk5pSHBNcmZlTStVRkxVR3Bm?=
 =?utf-8?B?UW1aYXJqNEk3OVVsNXN3d0pFZ3B1OTR6NzhQRWF3SThBbmN1eXJpc1BsTkJI?=
 =?utf-8?B?MEVRclM5WGF5OTh6U0VVYStJODlJSWlxY2x3alF3RGZtQ0NwblV2NzZZUG1t?=
 =?utf-8?B?MkFUb2VvNmFWUXlVeEQ4ckJOTm9Fb3gwRXdydndJdldqVEc0STBtbUxPTCtD?=
 =?utf-8?B?NmUvWVlVWVVUQkVXMmpqenJ3Y2E4d3lvS2gyQnYvNGdjWWRXU0tPTkwrSC9s?=
 =?utf-8?B?REdSdmJIY1hzRGIvMjAxeUhqbkROZzJmemdkaVhwSjNVeXpad3RYMi9HVno0?=
 =?utf-8?B?SGpPVCtmRjRJS25sNXIxWDZjaWlKS1dIZzNybS9JMktXa2dnNTNzUDJuK2dk?=
 =?utf-8?B?cUtXcHM1S1FxQWdSTDhRZWlkc3dQbTE1N0g3b1VGc1FJSG1ENzlGWUxLQUhl?=
 =?utf-8?B?eFIwSzZqS1pTTHVqb1hlNi9WdjA1Q21PeEtrdDhpRCtrN1ZXcVdDR1E0VTBj?=
 =?utf-8?B?bDVYR1VUWVBNUWoraU5SQ0NTSlBzM3BCenMwWVVxSTBaQ05PLzhTanoyMlpN?=
 =?utf-8?B?WlJkcDNnUkZ2S3JOVjZZbHNDSXlFSG9WK0VpbzYwNURRUjM1NGtOL1VsZDgy?=
 =?utf-8?B?RGgrZzJQYVZpUEYzQVh0dTluVjQ0eU9ickVndTY2a1lCSmlXMHpWTWcyQlZC?=
 =?utf-8?B?eWppU1o1TnJIM05PeG1NUEJMbjNQT29la0Qzdmdad25wdHhwUDZzUmxvQ1Uy?=
 =?utf-8?B?aTk2aFh2YWt5T3dTd0U3ZCtzTlk1SHFCMTRkWFo4SVBSSXE3VmJYYzJKMVpL?=
 =?utf-8?B?MlVna2xHY0p0QTlFSEJDTi9pVnNTN09CQ0xqcGVsZlBTMU1GcXVMUWgrVS9w?=
 =?utf-8?B?NWRESDkxbURHOWl1NTMwWHd3aUk4aUxRVlVvRE5YVkRINlg5eUtZZStKazdR?=
 =?utf-8?B?VHh5U0dBQTBrSC9LcCtSQ3kvTDVNdDF4bElkWUdTcjZicytTa05OV2lFeFF1?=
 =?utf-8?B?dkNld3JiMGRtRUxUR2ZhZ2hXZldxWE94Zk1ZOHFnc0szbWZ5Z2RZaTlaalZl?=
 =?utf-8?B?OWorbHlUdFlWRGx5QTRCY1U4K0tRVjRwdDVyZ2dDMnBjTTVQem1vSjVuSFoy?=
 =?utf-8?B?ZVVZRWZ0UkNUaERPNVljYTluMHNTYmN2dFdrSkFnckJLdFpUSVFEdkcwbERu?=
 =?utf-8?B?U0dKOG5zN3JXdHdJYW51Y2t2QTQ3RHZRYjlPQ3IwWGt4enBtVjlaMDd2R0RI?=
 =?utf-8?B?MU5LeDRySkhuSTdWYUR1NERHb2U0SVJhc21YNzNTWTlDaVVMTXRhNlFZejQ3?=
 =?utf-8?B?TTZqVVE0eW5WckF4cTlNemJWSUViSmZnQ2l1amluWHczS3Fock1PcHlLbWpB?=
 =?utf-8?B?T3lObHpWSmZ1MkZwN3VvSS9VZW1zRHhlTXFLRWxZQ0s2MWkyU0x6TjMxMlZR?=
 =?utf-8?B?emgxR04vekNtRWo0dWt1REd0c2JxSTVTSUYwS21NTDhWVUxtZkRSNU9yV1kr?=
 =?utf-8?B?WFl1NmlNazJONzVBZStja0kwdHpCNHNpWDd0ek5TVTUwdlpiSDdiUT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b001df39-0218-4365-ac25-08df4fdcfb4f
X-MS-Exchange-CrossTenant-AuthSource: SN7PR12MB8131.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 18:57:43.9720
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: euzGiTmstMCUjA7xhQJepWnaJkWOmY15P6fzjjxYtDDigXIn/SVcesFqcie3nE5dG0/Qd1Zj+OkiXDuu7fUeIg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB6952

On 12/1/26 11:53, Jason Gunthorpe wrote:
> On Tue, Dec 01, 2026 at 11:33:10AM -0600, Tom Lendacky wrote:
>>> eg you could give it a GUID and run it through the GUID mechanism.
>>
>> Currently the service_provider is used to route between a direct guest
>> request and an SVSM-based guest request, so the same mechanism could be
>> used to add a route for the TPM request.
> 
> Yeah that seems like a good thing to try to me.
> 
>>> What is the use case to share the pTPM's EK to the guest without any
>>> further interaction to the pTPM?
>>
>> My understanding of it is based on section 3.8 of the SNP 1.59 ABI. Given
>> that, having it be part of the current /sys/kernel/config/tsm/report/
>> seems to make sense.
> 
> That section is pretty clear and is more like what I imagined:
> 
>     The relying party receives the following objects:
>     * SEV attestation key certificate chain
>     * Guest attestation report
>     * TPM EK certificate chain
>     * TPM attestation key (AK) blob
>     * TPM quote
>     * TPM binding object (TPM_INFO structure. See Table
> 
> So tell me where they all come out of the uapi on the guest?
> 
> I think it should be
> 
>  sev-guest attestation driver (this patch)
>    1: evidence-get(amd-certificates)
>    2: evidence-get(amd-guest-report)
>    6: evidence-get(amd-tpm-info)
> 
>  amd-guest-ptpm attestation driver:
>    3: evidence-get(tpm ek)
>    4: evidence-get(tpm ak)
>    5: evidence-get(tpm signed quote)

3-5 could come from the host/hypervisor, it isn't required to come from
the guest since this is a pTPM relationship and not vTPM. This could use
existing host methods (which could include PCR logs as you referenced below).

> 
> This latter one should mirror how the eventual TPM/attestation adaptor
> will look.

Has there been any discussion about how this TPM/attestation adapter will
look? What is done today for 3-5?

Thanks,
Tom

> 
> Alternatively you skip #6 as part of the uAPI and instead kernel
> ensures #3 is authentic internally then userspace trusts it. Most of
> our guest/host tamper preventions are kept invisible to userspace.
> 
> I also think this is perhaps incomplete as a TPM quote without any of
> the PCR logs is of highly questionable utility.
> 
> In any case don't half implement a feature, you need to show how all
> of this works together, including the host to guest API for items 3-5.
> 
> I think you will have a much easier time to build it on top of Jiri's
> new uapi than trying to squeeze all of this into tsm_report. I'm not
> that excited about new creative tsm_report users at this point...
> 
> And all of section 3.8 is unambiguously attestation related..
> 
> Jason

