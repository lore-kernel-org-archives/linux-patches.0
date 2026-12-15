Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.67
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797305004;
	b=OSgcuFOEQbCsc+QJo5ItQzimE9nXHShCxMAGRHnbXfsV0OSLMBnpWR8PLM7lwGHdk+Mx
	 OZXOFZT4+3YoxuYpkvT3CFJeAdDrIccTWwB5ceMz1r5RcoeSkmmufgecFDSj3yE+upqs9
	 WahLYl+I/xwHUcrZAX1u8ClcI2xTeCGm9eIARSXAoqhCuhr45Z1fgnpEwTkqH8WYdrZ9t
	 +a/rolzwk3snEcIw4swSTwn7vEjrYjqbxnX9sttTjKrm3J+epv6WRbZYY7r8gdlHOCKt0
	 Xw1oeWjNAKb6+AZ/p1Qj/bmXx/Yk9m8w4KGbRpfSWWY/b1KvOe5grUFUce0GSAtyj5A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797305004;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=TYpqYwK0t5nAaPRkaQ+8PapGAJ/6aHSaUlpPQeoLPxY=;
	b=1hDB1iwhtn4xcohw0yFT65gE4FggbtKKsD8vyDGdyBuNeZ2bWRn+5B/4U2PL+H+0t8/1
	 2vCrCBCpxONPTBq9/KfVCe9Dt4zuNx1aaeTeTOdkuG3RDCaEaJZkslv1w+FFr6RvUnw52
	 ZJWRQ2MhOsElYCJSXqE1jIU4m7Fo7H2FUd1I+cvMlx1YC9nIQ3I992qo9O0PoNNTfTr4m
	 l1RJjUWm8DrYn5LAk3J4ZOJf6MnPobELj3kW0IYRcjWMZY1uPvEABOkBi5B20+vctdTgz
	 S4DNiq1RnLHfu7Uqoadr8F4crnkxYqtMU17toK4FAKlCG6kzr7LBg13WGk1ksoKjs4w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=xflWamfw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.67
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013067.outbound.protection.outlook.com [40.107.201.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 723BA606A31D;
	Tue, 15 Dec 2026 03:23:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 723BA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=xflWamfw
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=M9uuPbfOGtY9TCvCcaotjI3d5KwxG8eaWJzmO2atY1TduqIv/mGbZ0cjlkaLWa89GGZ0JDr7ApG4pUPAazsn8lkyYQcQZw3QnmrVuPf8bQOu0ErGe+Wa7MrRjPx86gWtxysi9H0wlD6Ej/1u8xVZdkUuzfTpSdnKjcj22w6tXGhwmWTVgWdUlyz2/dPBEnDNPjE0a9G4Mzu7Gs8m/fGnlwSS3MYZV3NC9wNHVylly65SXvxNNB5TP7mprqbDVwm46G4re0bqcZRhs00x+FqwdZW+Y9mlnqQeX6v3vy6a+4wGR977ROBQexJq130/Ie4rWvy5r7LYz1QLoVkP4UAdsA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TYpqYwK0t5nAaPRkaQ+8PapGAJ/6aHSaUlpPQeoLPxY=;
 b=KDLwY0IU+03AGcRxic/dh2nZIkdbNW4YHxBR3jv46N2QIg4QR+uUAEDFrxC7OK6JnIyhP7YffR+XbGnQY+j4kzV5KGJc+LKtKSj30MQWO9DwoRu+oKxTdxN168udIhXxVLJJkwKIaERxTQfOnZZr/XMhsJo7RtsPnViJLGPAJlqx0s5piPaKjSeKYG851QwEbbRJ9SQFarUjxXWl8CeFeyQWjmQLu2MRFjmxMJyyTAEGJDI5GVyKU7W6nFDw7QXzeIDAEfJj12dZyCo9FhV9QaGzA3h+uLQdyZhpNZDExjBvPmllr63HhYaz3TqJVscsn47IdxX6D6E5nwdCaYMj1g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TYpqYwK0t5nAaPRkaQ+8PapGAJ/6aHSaUlpPQeoLPxY=;
 b=xflWamfwIrCdm9nvpzpjGRTZ71+GcXZqsczCbxgdK6rkaU+0a0h+bM4t7MsKvdx+rdhVUVsdZCF8CTGNhd+46zfya6GYVwrHeCSrX+w/NxXojAmAs8rQVFScSz9N4WeCQZsKheVSEp5nf/go/+6L3re+NflnpqCamcJkibGlT+w=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 (2603:10b6:806:4db::10) by DM4PR12MB6614.namprd12.prod.outlook.com
 (2603:10b6:8:bb::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Tue, 15 Dec
 2026 03:23:17 +0000
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3]) by SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3%4]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 03:23:17 +0000
Message-ID: <9c9ae6cc-2ab5-4769-aa62-87bd5cda86c2@amd.com>
Date: Tue, 15 Dec 2026 14:23:07 +1100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v10 11/18] PCI/TSM: Remove the legacy bind and unbind
 interface
To: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>,
 linux-coco@lists.linux.dev
Cc: Alex Williamson <alex@shazbot.org>, Bjorn Helgaas <bhelgaas@google.com>,
 Catalin Marinas <catalin.marinas@arm.com>,
 Jacob Pan <jacob.pan@linux.microsoft.com>, Jason Gunthorpe <jgg@ziepe.ca>,
 Joerg Roedel <joro@8bytes.org>, Jonathan Cameron <jic23@kernel.org>,
 Jonathan Hunter <jonathanh@nvidia.com>, Kevin Tian <kevin.tian@intel.com>,
 Krishna Reddy <vdumpa@nvidia.com>, Lukas Wunner <lukas@wunner.de>,
 Nicolin Chen <nicolinc@nvidia.com>, Robin Murphy <robin.murphy@arm.com>,
 Samuel Ortiz <sameo@rivosinc.com>,
 Shameer Kolothum <shameerali.kolothum.thodi@huawei.com>,
 Steven Price <steven.price@arm.com>,
 Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>,
 Suzuki K Poulose <suzuki.poulose@arm.com>,
 Thierry Reding <thierry.reding@kernel.org>,
 Vasant Hegde <vasant.hegde@amd.com>, Will Deacon <will@kernel.org>,
 Xu Yilun <yilun.xu@linux.intel.com>, Ashish Kalra <ashish.kalra@amd.com>,
 Herbert Xu <herbert@gondor.apana.org.au>,
 Jonathan Cameron <jonathan.cameron@huawei.com>,
 Tom Lendacky <thomas.lendacky@amd.com>, kvm@vger.kernel.org,
 iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
 linux-pci@vger.kernel.org, linux-tegra@vger.kernel.org,
 patches@lists.linux.dev
References: <20261125081121.379481-1-aneesh.kumar@kernel.org>
 <20261125081121.379481-12-aneesh.kumar@kernel.org>
From: Alexey Kardashevskiy <aik@amd.com>
Content-Language: en-US
In-Reply-To: <20261125081121.379481-12-aneesh.kumar@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SY5PR01CA0010.ausprd01.prod.outlook.com
 (2603:10c6:10:1fa::19) To SA1PR12MB999228.namprd12.prod.outlook.com
 (2603:10b6:806:4db::10)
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
X-MS-TrafficTypeDiagnostic: SA1PR12MB999228:EE_|DM4PR12MB6614:EE_
X-MS-Office365-Filtering-Correlation-Id: 1ea5ffab-f341-4071-683b-08df5a5ac2dc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|7416014|18002099003|22082099003|10067099003|261021123027099003|261022075727099003|261022105027099003|261009223027099003|261026121527099003|261021121427099003|261022113327099003|261026140227099003|261102123227099003|261028144727099003|261102130727099003|6133799003|56012099006|4143699003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	gFtwEEEkNt1RwQLc18DiSpvygq/8q73p+9pHPPf8q98B3gDsiU6baltuvATlFQgoI/tt3PRA2po8lr9H0lR5c1D0TZ8EOVhN5ysOwiug8JJWpDQoQ+1t6nY+7bbnb7As0g/SIXEto/w3QnoFrpIWG7GXlaRMXIIiOorjq5GZXlmg3qT8vVmyHsfSOwVPUeOQXgUIjjgN99Dz37c5ptcj44rZP7VnrcK8c2j4jfPKXuEl0liucJl1XnWYt7XQknjv00RxokBiD/xXSfMXWCZ+g6y1tLOtaDuKi/8Ze+NLvpGx96mAaMdHnm5xjji76pHoBqbOPZQa0pcSK3n36E8VMSYZhnZvhZqxlRQ8+6fyqZfteau0KWKQH7hj1iTxqUGc61st5fQpTvruSU9haAZ08e9pGQfm90d3WBWHV5rw4UTKmpm1ZgDsPdtrww3WMwX8QVPQXse59u5fIL9CPwvQEwyBqcFBTyLCLie08n0B8Ug7pJSL+R40XzkFhuvChJWUiADhceugWa7AW4bD6yE/u9+DtlUricna2JsmqqRprCxg6OSNf+Z7f76Y1zzufWmhEipeY+/ywhWsYBXsnIcmecYBsfxer6yzW03J3iH0XAkiwnxFbAcVNsZgvCli+hnu3ggHXj4U1n/fjrkIipszsRS3BN7i8WBu7dg4QrO15zM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR12MB999228.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(18002099003)(22082099003)(10067099003)(261021123027099003)(261022075727099003)(261022105027099003)(261009223027099003)(261026121527099003)(261021121427099003)(261022113327099003)(261026140227099003)(261102123227099003)(261028144727099003)(261102130727099003)(6133799003)(56012099006)(4143699003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bnVydVJFL1ArWi85Y2tyTXdmRVZZWThma3lPaWdlYTVPcGxMZi9yOEdkekVP?=
 =?utf-8?B?ditBYS9ISjMwTEViNDcwVldHcnpsVVoyckxKTEVYeWxXVm5DTVUrYkkrMlFG?=
 =?utf-8?B?WWUrb004OStiTDdGaGswMGMvejQwcFVKTm1kZlNMRkpzV3UxTGZ6b1k4bS9u?=
 =?utf-8?B?NURsTHlvSU1KalJnMGRDdTkvTkpnY2l4dnJRV2p0ZFJSM3pJaG0wSHVjTW1a?=
 =?utf-8?B?bzlQdURmUGxtQUhrRzVlV1VhT2c0cXNpVXdGVVVoZXRBTmJSS0ZsZnViVjF3?=
 =?utf-8?B?OGZrdC9SeGVUMG1KbVdxZ2dpb3p6enRYM2o3WTJRS3NDRU9NOTZFSjNvWGR6?=
 =?utf-8?B?V1BPajh6NmZLUm5ZaWVCbndxVlRsb05SaWVFZW16S2o1WGsyRW13UGhvZ3pP?=
 =?utf-8?B?aG04TWNqS2FYTmZQeWVCTTY0WFlWclJ4UCtQVnNOeHdhRDVrV0NjazhkR0Iw?=
 =?utf-8?B?MGJKS0xHbnlEQnp1V0JVZVVLU3ZzWVJDd0VGdVRWOUFpZXVncDJDeEJtSmxX?=
 =?utf-8?B?VG1OWWh4Q3FTYVhJUnU1YkxqVlNWQmIzaEhSUEp1K0FqM0JIMUgxUkpTQzgv?=
 =?utf-8?B?SHpsVGlVS3hHMzVKMVVkNi8wR3NyMHdJLzI4VW9GYndjbFlUZlhCVzgvcnlh?=
 =?utf-8?B?bFM2M1BiRzR0SG5JUUQzQ08renkrNzVUVkdRZW1GSERyT0t0YzF3cWYyVEpE?=
 =?utf-8?B?MU5nSlk1NEx4WTRWY21pS3hDRm9DLzV3Ti9IUElpSkU3UjFNeWx3a2ttK2Nj?=
 =?utf-8?B?eCtYdHZnMWJpeUVIbVpJU0xCUmo0RnJoUjJJbTY5SGJyMmpvU0RaY2pMbjRG?=
 =?utf-8?B?R0VDRFF5QjdLS0tSdHdaQ0ZrbEhlUWwzL1YxNk82bFdKcENiUzlQTmtHRTlR?=
 =?utf-8?B?SmFRSTBNQWF4UlRmVHd4bFBPWlU5em1nMXlTaXNQdHV1bER6UzdQTCt6TGNk?=
 =?utf-8?B?RkRkRkZUR3hIMWMyUWRkMEpIT1dLenoxWHV0WDRzMGN5dURYaGFnNjZtSU54?=
 =?utf-8?B?UlRPRlZINU8zeUllY3lPVVRlVmJDVU9CbWxzNHFYSVkrWmorL1R2NmkwdHhz?=
 =?utf-8?B?NXp6cmg5ZUxPQ3phdVg0WHZwaCswZnBDTEg5bUVUc2xlUENRS1NMNDhQZGNn?=
 =?utf-8?B?NWFkckFaSnU2YlZhVmRGeUhEWmRVNTNRUnVaZlhPRC85Z0RWU3ZzYnJERWcw?=
 =?utf-8?B?N0pxNmovMGp6M1Q5c2FhcFJKMVFYM1VBeGZTY3psYlB3MUlkbkp1MlAxR0pm?=
 =?utf-8?B?b3U5cXNESEtxbVdtVi9mTDlkQTRvU0ZFWW5RZW96TW4zbTFSOWVPWFBScUdw?=
 =?utf-8?B?ZWtxc0IybzFWb0krYlJYUldYVk02N2JFOGFqTmd1dHlxeGd3L2RUUi8zbHI4?=
 =?utf-8?B?RnltMS84dVJvTDdJa1FPQmtMV0o3V0hjUDV0OGxscEprZGErM2g5bS9jU3Vr?=
 =?utf-8?B?TVFwQTZweFV5NVdQUVp3Y3lCNE1ONXhFVzhyTEgwSVYrMmtEYXZUWDI4czNO?=
 =?utf-8?B?cmRId3QreUhHTGdvRk43dVpnOTN1bkJOTU9GU0c0eW8xY3NZM2dyOVdWTG9H?=
 =?utf-8?B?UEtJbVJqVDdxTnhLTmpoaXM1WVh5bTRXRklnaHUyZ2dTMm1LVERvMWdNNTIx?=
 =?utf-8?B?NFIrWERGbzB4UHpGT0JJSDRPNUlZa04xYnJXRDFMREwvQzFRZVEvVGkyUXl2?=
 =?utf-8?B?ZzhzeFQ4U2hSTjk5WHJGSk8rRTI5U3hpK29GMHRhTXh5U1ptaC9WSUFvOE9S?=
 =?utf-8?B?alVDbFhMelN3ejFBdmZzWXBpdkx6ZUdzd0N3em5qNVduNUxxWG9lTzkvVG5T?=
 =?utf-8?B?bXE3WFJZS0JCVnV1eWthTi9VWlBtTld2YTMxVldmYndoSHB0dUowSmNDRkZi?=
 =?utf-8?B?ZU9tNVNUSk9ML2pjanh6UW9XNmc2WUdRWjMvcjhNNFNlckdLTlIvVU5zWjZN?=
 =?utf-8?B?V3lUaFRUWEYxbUJMdUFBKzNkcW96VERldlBKUjJRMEJmQVFhUVp5eDExT0g4?=
 =?utf-8?B?NmZEdld2a0lTTHFSZnZUR0xlZ0ZTRkViNnEvNitHNzdWeFRJY0xSS2o0Rjhv?=
 =?utf-8?B?SHozcmMwY3Z3Ukl6c2NYNGE3ZWJsQkE0ei9BVnp2ZFIxanNCcndRQVoyVU1M?=
 =?utf-8?B?OWJwQ3BvTDJoWW9DQnpHTW5DMlFHNnZoQmZjbm1rRWhFekdjNWtWNDUwS2Ft?=
 =?utf-8?B?Q0orNlhEdzUreDlDdWNUajdXZGlVZUc1TzF5WFBVVzhYYmk1czAyUFJzVGdD?=
 =?utf-8?B?bDZub3U2ek5LaTZ6aENDK244NHk3eFkvOU5YM2NFRTMvdmRiUitzSEQzOWVO?=
 =?utf-8?B?a0NqUzQ1bzVQKzkvK1BBWUFKb2xCZFZkVUhSR2lDUFhYS0FhQk1hQT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1ea5ffab-f341-4071-683b-08df5a5ac2dc
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB999228.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 03:23:17.3859
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6jyD5ScKNRKyZ1IVs0f9ShaATasyusSYvBOjkjZe0nuZW/BX2rZWPhTtYrbG4S/7WBVuzk7j+QOkuGNK7qL2EQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB6614

On 25/11/26 19:11, Aneesh Kumar K.V (Arm) wrote:
> Remove pci_tsm_bind(), pci_tsm_unbind(), their callbacks and the pci_tdi
> structure. Device security state will be managed through vIOMMU
> operations.
> 
> Remove the bound sysfs attribute and its ABI documentation, since they
> report state maintained by the removed interface.
> 
> Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
> ---
>   Documentation/ABI/testing/sysfs-bus-pci |  14 ---
>   drivers/pci/tsm.c                       | 150 +-----------------------
>   include/linux/pci-tsm.h                 |  34 +-----
>   3 files changed, 2 insertions(+), 196 deletions(-)
> 
> diff --git a/Documentation/ABI/testing/sysfs-bus-pci b/Documentation/ABI/testing/sysfs-bus-pci
> index 2906257eb610..ab9083f3b0d3 100644
> --- a/Documentation/ABI/testing/sysfs-bus-pci
> +++ b/Documentation/ABI/testing/sysfs-bus-pci
> @@ -678,20 +678,6 @@ Description:	(RO) Return PCI device name of this device's DSM (Device
>   		PCIe switch port. This is a "link" TSM attribute, see
>   		Documentation/ABI/testing/sysfs-class-tsm.
>   
> -What:		/sys/bus/pci/devices/.../tsm/bound
> -Contact:	linux-coco@lists.linux.dev
> -Description:	(RO) Return the device name of the TSM when the device is in a
> -		TDISP (TEE Device Interface Security Protocol) operational state
> -		(LOCKED, RUN, or ERROR, not UNLOCKED). Bound devices consume
> -		platform TSM resources and depend on the device's configuration
> -		(e.g. BME (Bus Master Enable) and MSE (Memory Space Enable)
> -		among other settings) to remain stable for the duration of the
> -		bound state. This attribute is only visible for devices that
> -		support TDISP operation, and it is only populated after
> -		successful connect and TSM bind. The TSM bind operation is
> -		initiated by VFIO/IOMMUFD. This is a "link" TSM attribute, see
> -		Documentation/ABI/testing/sysfs-class-tsm.
> -
>   What:		/sys/bus/pci/devices/.../authenticated
>   Contact:	linux-pci@vger.kernel.org
>   Description:
> diff --git a/drivers/pci/tsm.c b/drivers/pci/tsm.c
> index 73f16a9a78ef..ddff81554372 100644
> --- a/drivers/pci/tsm.c
> +++ b/drivers/pci/tsm.c
> @@ -337,95 +337,6 @@ void pci_tsm_context_put(struct pci_dev *pdev)
>   }
>   EXPORT_SYMBOL_GPL(pci_tsm_context_put);
>   
> -/*
> - * Note, this helper only returns an error code and takes an argument for
> - * compatibility with the pci_walk_bus() callback prototype. pci_tsm_unbind()
> - * always succeeds.
> - */
> -static int __pci_tsm_unbind(struct pci_dev *pdev, void *data)
> -{
> -	struct pci_tdi *tdi;
> -	struct pci_tsm_pf0 *tsm_pf0;
> -
> -	lockdep_assert_held(&pci_tsm_rwsem);
> -
> -	if (!pdev->tsm)
> -		return 0;
> -
> -	tsm_pf0 = to_pci_tsm_pf0(pdev->tsm);
> -	guard(mutex)(&tsm_pf0->lock);
> -
> -	tdi = pdev->tsm->tdi;
> -	if (!tdi)
> -		return 0;
> -
> -	to_pci_tsm_ops(pdev->tsm)->unbind(tdi);
> -	pdev->tsm->tdi = NULL;
> -
> -	return 0;
> -}
> -
> -void pci_tsm_unbind(struct pci_dev *pdev)
> -{
> -	guard(rwsem_read)(&pci_tsm_rwsem);
> -	__pci_tsm_unbind(pdev, NULL);
> -}
> -EXPORT_SYMBOL_GPL(pci_tsm_unbind);
> -
> -/**
> - * pci_tsm_bind() - Bind @pdev as a TDI for @kvm
> - * @pdev: PCI device function to bind
> - * @kvm: Private memory attach context
> - * @tdi_id: Identifier (virtual BDF) for the TDI as referenced by the TSM and DSM
> - *
> - * Returns 0 on success, or a negative error code on failure.
> - *
> - * Context: Caller is responsible for constraining the bind lifetime to the
> - * registered state of the device. For example, pci_tsm_bind() /
> - * pci_tsm_unbind() limited to the VFIO driver bound state of the device.
> - */
> -int pci_tsm_bind(struct pci_dev *pdev, struct kvm *kvm, u32 tdi_id)
> -{
> -	struct pci_tsm_pf0 *tsm_pf0;
> -	struct pci_tdi *tdi;
> -
> -	if (!kvm)
> -		return -EINVAL;
> -
> -	guard(rwsem_read)(&pci_tsm_rwsem);
> -
> -	if (!pdev->tsm)
> -		return -EINVAL;
> -
> -	if (!is_link_tsm(pdev->tsm->tsm_dev))
> -		return -ENXIO;
> -
> -	tsm_pf0 = to_pci_tsm_pf0(pdev->tsm);
> -	guard(mutex)(&tsm_pf0->lock);
> -
> -	/* Resolve races to bind a TDI */
> -	if (pdev->tsm->tdi) {
> -		if (pdev->tsm->tdi->kvm != kvm)
> -			return -EBUSY;
> -		return 0;
> -	}
> -
> -	tdi = to_pci_tsm_ops(pdev->tsm)->bind(pdev, kvm, tdi_id);
> -	if (IS_ERR(tdi))
> -		return PTR_ERR(tdi);
> -
> -	pdev->tsm->tdi = tdi;
> -
> -	return 0;
> -}
> -EXPORT_SYMBOL_GPL(pci_tsm_bind);
> -
> -static void pci_tsm_unbind_all(struct pci_dev *pdev)
> -{
> -	pci_tsm_walk_fns_reverse(pdev, __pci_tsm_unbind, NULL);
> -	__pci_tsm_unbind(pdev, NULL);
> -}
> -
>   static int __pci_tsm_disconnect(struct pci_dev *pdev)
>   {
>   	struct pci_tsm_pf0 *tsm_pf0 = to_pci_tsm_pf0(pdev->tsm);
> @@ -434,8 +345,6 @@ static int __pci_tsm_disconnect(struct pci_dev *pdev)
>   	/* disconnect() mutually exclusive with subfunction pci_tsm_init() */
>   	lockdep_assert_held_write(&pci_tsm_rwsem);
>   
> -	pci_tsm_unbind_all(pdev);
> -
>   	/*
>   	 * Refuse to disconnect the link until all contexts have been released.
>   	 *
> @@ -489,33 +398,6 @@ static ssize_t disconnect_store(struct device *dev,
>   }
>   static DEVICE_ATTR_WO(disconnect);
>   
> -static ssize_t bound_show(struct device *dev,
> -			  struct device_attribute *attr, char *buf)
> -{
> -	struct pci_dev *pdev = to_pci_dev(dev);
> -	struct pci_tsm_pf0 *tsm_pf0;
> -	struct pci_tsm *tsm;
> -	int rc;
> -
> -	ACQUIRE(rwsem_read_intr, lock)(&pci_tsm_rwsem);
> -	if ((rc = ACQUIRE_ERR(rwsem_read_intr, &lock)))
> -		return rc;
> -
> -	tsm = pdev->tsm;
> -	if (!tsm)
> -		return sysfs_emit(buf, "\n");
> -	tsm_pf0 = to_pci_tsm_pf0(tsm);
> -
> -	ACQUIRE(mutex_intr, ops_lock)(&tsm_pf0->lock);
> -	if ((rc = ACQUIRE_ERR(mutex_intr, &ops_lock)))
> -		return rc;
> -
> -	if (!tsm->tdi)
> -		return sysfs_emit(buf, "\n");
> -	return sysfs_emit(buf, "%s\n", dev_name(&tsm->tsm_dev->dev));
> -}
> -static DEVICE_ATTR_RO(bound);
> -
>   static ssize_t dsm_show(struct device *dev, struct device_attribute *attr,
>   			char *buf)
>   {
> @@ -570,13 +452,6 @@ static umode_t pci_tsm_attr_visible(struct kobject *kobj,
>   	if (pci_tsm_link_group_visible(kobj)) {
>   		struct pci_dev *pdev = to_pci_dev(kobj_to_dev(kobj));
>   
> -		if (attr == &dev_attr_bound.attr) {
> -			if (is_pci_tsm_pf0(pdev) && has_tee(pdev))
> -				return attr->mode;
> -			if (pdev->tsm && has_tee(pdev->tsm->dsm_dev))
> -				return attr->mode;
> -		}
> -
>   		if (attr == &dev_attr_dsm.attr) {
>   			if (is_pci_tsm_pf0(pdev))
>   				return attr->mode;
> @@ -603,7 +478,6 @@ DEFINE_SYSFS_GROUP_VISIBLE(pci_tsm);
>   static struct attribute *pci_tsm_attrs[] = {
>   	&dev_attr_connect.attr,
>   	&dev_attr_disconnect.attr,
> -	&dev_attr_bound.attr,
>   	&dev_attr_dsm.attr,
>   	NULL
>   };
> @@ -693,22 +567,6 @@ static struct pci_dev *find_dsm_dev(struct pci_dev *pdev)
>   	return NULL;
>   }
>   
> -/**
> - * pci_tsm_tdi_constructor() - base 'struct pci_tdi' initialization for link TSMs
> - * @pdev: PCI device function representing the TDI
> - * @tdi: context to initialize
> - * @kvm: Private memory attach context
> - * @tdi_id: Identifier (virtual BDF) for the TDI as referenced by the TSM and DSM
> - */
> -void pci_tsm_tdi_constructor(struct pci_dev *pdev, struct pci_tdi *tdi,
> -			     struct kvm *kvm, u32 tdi_id)
> -{
> -	tdi->pdev = pdev;
> -	tdi->kvm = kvm;
> -	tdi->tdi_id = tdi_id;
> -}
> -EXPORT_SYMBOL_GPL(pci_tsm_tdi_constructor);
> -
>   /**
>    * pci_tsm_link_constructor() - base 'struct pci_tsm' initialization for link TSMs
>    * @pdev: The PCI device
> @@ -788,12 +646,6 @@ int pci_tsm_register(struct tsm_dev *tsm_dev)
>   	return 0;
>   }
>   
> -static void pci_tsm_fn_exit(struct pci_dev *pdev)
> -{
> -	__pci_tsm_unbind(pdev, NULL);
> -	tsm_remove(pdev->tsm);
> -}
> -
>   /**
>    * __pci_tsm_destroy() - destroy the TSM context for @pdev
>    * @pdev: device to cleanup
> @@ -831,7 +683,7 @@ static void __pci_tsm_destroy(struct pci_dev *pdev, struct tsm_dev *tsm_dev)
>   		if (pci_tsm_disconnect(pdev))
>   			pci_warn(pdev, "TSM connection is still in use\n");
>   	} else {
> -		pci_tsm_fn_exit(pdev);
> +		tsm_remove(pdev->tsm);

Tested-by: Alexey Kardashevskiy <aik@amd.com>
Reviewed-by: Alexey Kardashevskiy <aik@amd.com>

it is not this patch problem but I have a question - for a PF __pci_tsm_disconnect() + tsm_remove() execute but for a VF - only tsm_remove(), no unlock(), feels asymmetrical. May be the host wants to do something on that VF on teardown (then I'd keep pci_tsm_fn_exit() as a placeholder)? Thanks,


>   	}
>   }
>   
> diff --git a/include/linux/pci-tsm.h b/include/linux/pci-tsm.h
> index 38b03d71e3f3..e6fe099f2cc9 100644
> --- a/include/linux/pci-tsm.h
> +++ b/include/linux/pci-tsm.h
> @@ -6,7 +6,6 @@
>   
>   struct pci_tsm;
>   struct tsm_dev;
> -struct kvm;
>   
>   /*
>    * struct pci_tsm_ops - manage confidential links and security state
> @@ -30,16 +29,12 @@ struct pci_tsm_ops {
>   	 * @connect: establish / validate a secure connection (e.g. IDE)
>   	 *	     with the device
>   	 * @disconnect: teardown the secure link
> -	 * @bind: bind a TDI in preparation for it to be accepted by a TVM
> -	 * @unbind: remove a TDI from secure operation with a TVM
>   	 *
>   	 * Context: @probe, @remove, @connect, and @disconnect run under
>   	 * pci_tsm_rwsem held for write to sync with TSM unregistration and
>   	 * mutual exclusion of @connect and @disconnect. @connect and
>   	 * @disconnect additionally run under the DSM lock (struct
>   	 * pci_tsm_pf0::lock) as well as @probe and @remove of the subfunctions.
> -	 * @bind and @unbind run under pci_tsm_rwsem held for read
> -	 * and the DSM lock.
>   	 */
>   	struct_group_tagged(pci_tsm_link_ops, link_ops,
>   		struct pci_tsm *(*probe)(struct tsm_dev *tsm_dev,
> @@ -47,9 +42,6 @@ struct pci_tsm_ops {
>   		void (*remove)(struct pci_tsm *tsm);
>   		int (*connect)(struct pci_dev *pdev);
>   		void (*disconnect)(struct pci_dev *pdev);
> -		struct pci_tdi *(*bind)(struct pci_dev *pdev,
> -					struct kvm *kvm, u32 tdi_id);
> -		void (*unbind)(struct pci_tdi *tdi);
>   	);
>   
>   	/*
> @@ -69,25 +61,12 @@ struct pci_tsm_ops {
>   	);
>   };
>   
> -/**
> - * struct pci_tdi - Core TEE I/O Device Interface (TDI) context
> - * @pdev: host side representation of guest-side TDI
> - * @kvm: TEE VM context of bound TDI
> - * @tdi_id: Identifier (virtual BDF) for the TDI as referenced by the TSM and DSM
> - */
> -struct pci_tdi {
> -	struct pci_dev *pdev;
> -	struct kvm *kvm;
> -	u32 tdi_id;
> -};
> -
>   /**
>    * struct pci_tsm - Core TSM context for a given PCIe endpoint
>    * @pdev: Back ref to device function, distinguishes type of pci_tsm context
>    * @dsm_dev: PCI Device Security Manager for link operations on @pdev
>    * @tsm_dev: PCI TEE Security Manager device for Link Confidentiality or Device
>    *	     Function Security operations
> - * @tdi: TDI context established by the @bind link operation
>    *
>    * This structure is wrapped by low level TSM driver data and returned by
>    * probe()/lock(), it is freed by the corresponding remove()/unlock().
> @@ -103,7 +82,6 @@ struct pci_tsm {
>   	struct pci_dev *pdev;
>   	struct pci_dev *dsm_dev;
>   	struct tsm_dev *tsm_dev;
> -	struct pci_tdi *tdi;
>   };
>   
>   /**
> @@ -163,10 +141,6 @@ int pci_tsm_pf0_constructor(struct pci_dev *pdev, struct pci_tsm_pf0 *tsm,
>   void pci_tsm_pf0_destructor(struct pci_tsm_pf0 *tsm);
>   int pci_tsm_doe_transfer(struct pci_dev *pdev, u8 type, const void *req,
>   			 size_t req_sz, void *resp, size_t resp_sz);
> -int pci_tsm_bind(struct pci_dev *pdev, struct kvm *kvm, u32 tdi_id);
> -void pci_tsm_unbind(struct pci_dev *pdev);
> -void pci_tsm_tdi_constructor(struct pci_dev *pdev, struct pci_tdi *tdi,
> -			     struct kvm *kvm, u32 tdi_id);
>   int pci_tsm_context_get(struct pci_dev *pdev, struct tsm_dev *tsm_dev);
>   void pci_tsm_context_put(struct pci_dev *pdev);
>   #else
> @@ -177,13 +151,7 @@ static inline int pci_tsm_register(struct tsm_dev *tsm_dev)
>   static inline void pci_tsm_unregister(struct tsm_dev *tsm_dev)
>   {
>   }
> -static inline int pci_tsm_bind(struct pci_dev *pdev, struct kvm *kvm, u64 tdi_id)
> -{
> -	return -ENXIO;
> -}
> -static inline void pci_tsm_unbind(struct pci_dev *pdev)
> -{
> -}
> +
>   static inline int
>   pci_tsm_context_get(struct pci_dev *pdev, struct tsm_dev *tsm_dev)
>   {

-- 
Alexey

