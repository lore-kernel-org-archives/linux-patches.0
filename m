Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796190015;
	b=hydBSckvUWa4Kg7igWXTLpQqUxvCTtvosX/sRCkUUfeBUghI2Z5xCWSM+QyFUE8UWiPK
	 wfzpkMHxFJNeIk87KwPsTQLadpclP7Xk7KVZdH34rE9mu2JonbrO+zt7RKWZ37EnC2o6r
	 Xh0mjTCksAHJNEhBYdaJI24jdwd6mAPTuEJ7aS2wuBnnpuiM3MbQghbohTXtzhfnhKe36
	 XPiCNcl8MPozI0MWl1owNhzAArv4WE+i8jj5lEV7aLhZBoUvKekhd2lKhks93RLebpCWW
	 Y6V9/Ms3LGEZoGjwDhDJUAGsV1kz7lrSsaJAk6qT6YinTfUoWj/d1td4hX/SJNDIoFw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796190015;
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
	bh=yVyuiboe3T4Rvo7h8AzYnEr59w5uCAq4CGLxtnqdZWU=;
	b=mkRIDFmk1JEFpGco8vhuqMdniZ7yrtOKVSnwgYgx2bDa0R/DwMPs0spGJRFSmufCTqvI
	 PtOJuXqCBLQv7nEIRGNyQFvJ1DU7l8+/nvhvOAjiaKJGgmyLYsodfR+VyK7QWAU9VdDXE
	 4TYccVbNOOOvXHPUNcrVXHKKg5oYC6LyH+4XFYtbKYmOmLNGh3Izpwdyo2X5xkINl94vU
	 EfLuoydWLhwoO+CC7DeDVlKRQOI4P85KZqUq+SxbkNWZucPdKGR8oLXs/PaVUcg6Icqj1
	 CBjS8Jq6CXVR4BjeKxSujpEt46xx9jEoLPPagj4ZdxgwZHbtYEtrYHt5FodR3bB/RnQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=P8boJGaB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.41
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013041.outbound.protection.outlook.com [40.93.201.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADDA0606A322;
	Wed,  2 Dec 2026 05:40:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADDA0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=P8boJGaB
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fZrLiWCIyF4/mg9CbwSk9vnnNrdf/9SDeKF13kYp50FDBC2loR6wuSU3OHuY1WvpT7b194RAFz9ACldEbznFrjI814yRN5E1Wyp+QdTAguoeutdCzrmUpjoPyG8zOnT8zFCBrXUCC0pgx033xE/p46GSOC6lvnUk9cfGA50MdO90LcTyLBKb4aam7VmF2N+zYXvWHYy1A/QOOfHDNYPi91dsuJ+0prryLLKZO58n+zjTi1pFQ3ZPl7JYim0lbikEC9qiKVc2Y5j9hTJ9ARGfCHYSVpQAUTL/W+LmBgVApt/7RHM9tZShY2CHZyut3N8tUam9GtNosMcB98TmycBT+A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yVyuiboe3T4Rvo7h8AzYnEr59w5uCAq4CGLxtnqdZWU=;
 b=jPev312x7OWus9BfZ0XibcF5Mt6/Vqy2xhJR33qXwX6tjKjhZbjYrUepY0Sxch704okb6kENslaRO0KeAO8M1kE7a8ec5czbPt4MqOmTaN/YTGiqiEI3OJcuHej0vCHxFleZnUyr9b3TqNQ4z0IVbmiglUql66vdxvS1qwQ+KVlJtPrUebw/PNp+2vautkwqB0zWYC6hJ7SNdw1eOCyycu+Lx32CZdfyoobWMEMXfmVCK+Kml5c4Moc5FIfcVmbLvJ3DUsUHwqGTPOqyeY56yGuAK+0T6XSAU+DKIqGVeQcqbDToGzrHBGv9OxvfME2+dWwUMnpqN5Pyc1Xn33XKAg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yVyuiboe3T4Rvo7h8AzYnEr59w5uCAq4CGLxtnqdZWU=;
 b=P8boJGaBwkbAHk5d9QibUZsiU9e/vyar8eh+8KyRyFF1lnmCMlDvBbW7qC/xQP5oUcHrspO443MUskvT0wiZski+XXd1PHCyO0wzkgNbM39W1M51hjYynLM5Jfh3IkACezmdiu9QVDDPuLXf50eNZ42FkAds8GRZV2JkPkcOVgA=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 (2603:10b6:806:4db::10) by PH7PR12MB5832.namprd12.prod.outlook.com
 (2603:10b6:510:1d7::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 05:40:06 +0000
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3]) by SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3%6]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 05:40:04 +0000
Message-ID: <1266b093-68e6-4b0f-82c7-0ba624c84189@amd.com>
Date: Wed, 2 Dec 2026 16:39:54 +1100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 01/10] PCI/TSM: Report active IDE streams per host
 bridge
To: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
 Jason Gunthorpe <jgg@ziepe.ca>
Cc: linux-coco@lists.linux.dev, Dan Williams <djbw@kernel.org>,
 Leon Romanovsky <leon@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
 Jonathan Cameron <jonathan.cameron@huawei.com>,
 Xu Yilun <yilun.xu@linux.intel.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 "Rafael J . Wysocki" <rafael@kernel.org>, Steven Price
 <steven.price@arm.com>, Suzuki K Poulose <suzuki.poulose@arm.com>,
 Lukas Wunner <lukas@wunner.de>, Ashish Kalra <ashish.kalra@amd.com>,
 Tom Lendacky <thomas.lendacky@amd.com>,
 Herbert Xu <herbert@gondor.apana.org.au>, driver-core@lists.linux.dev,
 linux-pci@vger.kernel.org, kvm@vger.kernel.org, patches@lists.linux.dev,
 Dan Williams <dan.j.williams@intel.com>
References: <20261123083337.2731019-1-aneesh.kumar@kernel.org>
 <20261123083337.2731019-2-aneesh.kumar@kernel.org>
 <f377271d-353f-4c8e-94d5-98159a66ab28@amd.com>
 <20261124024842.GB9566@ziepe.ca> <yq5azeux9xxm.fsf@kernel.org>
From: Alexey Kardashevskiy <aik@amd.com>
Content-Language: en-US
In-Reply-To: <yq5azeux9xxm.fsf@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SY5PR01CA0048.ausprd01.prod.outlook.com
 (2603:10c6:10:1fc::18) To SA1PR12MB999228.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA1PR12MB999228:EE_|PH7PR12MB5832:EE_
X-MS-Office365-Filtering-Correlation-Id: 866104c0-2a6c-4dc1-eb0e-08df5036b73c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|1800799024|23010399003|366016|10067099003|56012099006|261022075727099003|261022113327099003|261022115727099003|261021135927099003|261026121527099003|261021123027099003|261026130827099003|261021121427099003|261022105027099003|261021130227099003|261026140227099003|261028144727099003|261102123227099003|11063799006|261009223027099003|22082099003|18002099003|4143699003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	MN8LgQfR+mUvE+OWKrNq6kX9MVpRttvX4cUomZksC0bFXqMiKhbur8/6jJ+f4tHtYgUNupzLiM8OgEkzANWK5E9+I1OjvcJRfO4PB6zpY4smwgG3jv7YbwoMgIHGFMPDtN6CGpHkfjgh5FU5vACANnZB4YGvr2NBvn/qfp/4gwPEmkVpBeDwsurmnIU5G18uY0BdaTL4nrzMRnxpH7yX6+SlgEePlU/XuUc+8o9kX0q9liYb8n7Jhvfu9uj2ZflYb0GF0i0R0rCCD37UeBTjFWuYnhtc3Cqh94p6x/9v8gVa48CrgFt+Vk4yTiyqFKYbreBSfo3SH01cvJCHaSt9NN7KT6uDGxPOLEq/6+j/0H3TFpggiWfHF4kqmEHpJqZGGfJmYzkb9iQF3Ufoix/VqurZ0eX+OyRXXZvUdyvo/j4SXp/I+2robqx7yJrqNT4udxc8RcVqT9pgHy1T7LDchEEIVRIpB9vONc2AHwPzurawzWio0wqx24UPQfuc+Y3qUgVsfrN4VCvKcYmNmOAZX0GO5kybY6HJpmcF9PCLl1W4BUy7NuB+9+Zvt6SPn8DM2/Aajt8mNERpHyPMxgV4ElhE1WkCbHXQWJFlk3ETt1+kWaBF/pidtxXD4tFaCov2
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR12MB999228.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(23010399003)(366016)(10067099003)(56012099006)(261022075727099003)(261022113327099003)(261022115727099003)(261021135927099003)(261026121527099003)(261021123027099003)(261026130827099003)(261021121427099003)(261022105027099003)(261021130227099003)(261026140227099003)(261028144727099003)(261102123227099003)(11063799006)(261009223027099003)(22082099003)(18002099003)(4143699003)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?RjY2Qm9rTVRKNHdqbDBDWXVKN2VuRkJ5Z2hPb3lycnI0aGczS2wrTVE5TEZI?=
 =?utf-8?B?ZGtkU0pCc2hxc0RmOGlmYmlpL3l1VHJJMWxTeHpvSTFZL2JPVWhUeUxwU25h?=
 =?utf-8?B?NWJWSmdTYkdPQVRHakRhbG0xU0xaL3RpdEZLUnpnbzRhTkZVclppMWUycmRU?=
 =?utf-8?B?YTBveW9neFVqQ0dkWUVJdHpFemdFMU5mZkUvTThpK054S0oxTERERVVJRDRO?=
 =?utf-8?B?MUJrYXlJOEVIb3grcUpHRWtkNXg3MW1iWG0waVQ4L2xIZTdENXUvcTV5Z1hL?=
 =?utf-8?B?TVBrWmNnMkdpSWh3UVBOSmNoWVp4NDJvSFlKdFZSeGk5d1h4QjRHeU5lYmR2?=
 =?utf-8?B?aWl6ckRudnZYWHJDbytCdU95b3puM216bzBRY0UySHRVaHdwZlRTSUc1ZWtD?=
 =?utf-8?B?N0xBZXRtWGY2aXU2MDJrQ3I4ZUVQVnpubHJhK3R4K0p0NytXajBFeWNHMjBV?=
 =?utf-8?B?dTNYVWUyUnNZOFdFaFhVdC9sRVdyU3ZxY0tHMEIwWlpkUmJrVVhSVDBPaEUx?=
 =?utf-8?B?VnJzaFJ1bkZJZ2R0QUtHOWRLc2tJbmtZOGhJdlhFenh0aXBoREk4TUxrY0Q3?=
 =?utf-8?B?RlJLKzZNR0pYbHMrbjl0N0dsTGt3emlMekp4YUdGTlNpbityZFFFMnIvRmU0?=
 =?utf-8?B?SWZiK24wMURLVlZIeXZhUlcwa1gyRmV6eE5ucUhNdG5NcWpMU0lWdjlpMkRt?=
 =?utf-8?B?TnJiZnlxU3dXMHY3dituM09uRmlQMEZldDRlSFJoSmxJUklGSUluT0NRME50?=
 =?utf-8?B?NkI4SzdjaDZkRUxGMEU0ZENDZEliMjRhdlJDT3QwdFU2L1ZOcGVhS3NlcC9G?=
 =?utf-8?B?T3Q3SG1qbndkbjl4S2E3SXRUaHFlOEVZdkR2ZnMxZWZiYnV5MVJSWHAyYU05?=
 =?utf-8?B?UmRPa3B4aGRLZnFKcDNDdklZMEVhMGFpNEtLYXhPand5eXg5ZHcrYmgxTG1Q?=
 =?utf-8?B?OEdEZ0tPMWZTTXBBZHBRQmQ0TGVQM052Zi85MER0QTVZYkZBakRzVHVWdC9k?=
 =?utf-8?B?blowcCtHdTY2VkpHQk1HUkRZenhLWXRVejNZYy8vbUJ6OVhoRHI3ZFBuK09U?=
 =?utf-8?B?a1VOVktsU1VDbkRDM1UyQXdwdmdSS3NmMDZWU0hnbWtxSk1RckZ5MW5uTzBN?=
 =?utf-8?B?RDFSTDVDSzh4UDVZSUpYQkNQbHZPa0hPWHJ2SW13R092N2tEK1Rwc0dBR3Nu?=
 =?utf-8?B?ZUN0bjlsZGtod3FvNktUaWZ0MG9Zb0dtWWFCYkZYWFQ5eWg1YVBqRUJvYWZ5?=
 =?utf-8?B?dFdWTHdJM3FKWDhVZ2V6eWJ3ei9ZVzNFSEh5dm9HdzNCa3BXYzFlMFdGSzRi?=
 =?utf-8?B?NWlqWGZZcUE0SGFiOW1mbmVjV2lEQTU1dmE1RVFXWmF2V0dXdUZHaS9VcEdm?=
 =?utf-8?B?TzMvQi9PR3NYVmxYd3JMMXllT211WHpPMTZJU3VIck9oejVnY05SRnQ4bzhs?=
 =?utf-8?B?TEZUdEU3YS85aDBVT3NySG52NkROZUg5UW04dE1QSXd1bjc2S20xak9peXBB?=
 =?utf-8?B?NGkvM1NleS9NTHQ0cnIvemlUbHZtUW9MQlhYWFZhSjVwRXdja3NJbldsd2JD?=
 =?utf-8?B?aVd0OXlwaFZzYWxvVFc4N1kxRytzb00xNGJHRnFLS2loNWtQV1VTc2ZHNkZk?=
 =?utf-8?B?b2N2Q3dXcVFCYnZma0V5NGZtaXAxWGp5cVJmRVRWbkNJQnQ0dTRPQWhJSHpj?=
 =?utf-8?B?SVRyQWMyNndieU1wSFVseHg5Qk84TFBHTFNLMXNpektsTGxuVmZ3QWJONG9H?=
 =?utf-8?B?R2FPREFuQnZNWGs3RVA1TFdaZVRERUlDZnJ3aDM4cFRHL0FCbnNvMzJpMThU?=
 =?utf-8?B?bXZRdm50TGtIc0tXK1BhOVNCcktmcThDVDJES0pjT010NERjaG9zbFdkRkhn?=
 =?utf-8?B?WGMrZW1aYzdWK1RFQ1NsNVFEOHV1MWdLdkg4YXhVT0ZHWEliZ3BoUDFVMTlI?=
 =?utf-8?B?SE45QmdJV1BMTHk0MlZVS29mTnV4THJnalcyVTNMclBPVlFaTm9rTEo1ZjQ0?=
 =?utf-8?B?M2w2YVJCSjN5bjJVTDlZK2diUkFsMzVUYm1uekRsZWZyZ3p0Z2JhYmlrRHFY?=
 =?utf-8?B?Yi9YdWNNK0RENUNuM29lMUNTb3ZhMjlCQzZuWCsvZk83VnNqRVRsR3luVGZm?=
 =?utf-8?B?My9jb1BGRDdhUm4rQmh4ZHpMUVIzc0hGYkNWTXNQcldIRVR6NnJTYW5WaW1V?=
 =?utf-8?B?TkhTM0xWdGFpbDNKcjM2MEV4UVdrSFpjRGdpakhRd3NyNjhqTmZFZTdhTkRV?=
 =?utf-8?B?TUhWMEwyTTRSMU11bGxsL25ncEtFVkpLNFl1K1ZEOXRBN0k1ekxhTmNBMGto?=
 =?utf-8?Q?y3L+NqgtOA1I+AvSMb?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 866104c0-2a6c-4dc1-eb0e-08df5036b73c
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB999228.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 05:40:04.3786
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: cnL+ROJtYGh/6p3l9IB5yqK+/+HCprknDyo52X5GBIEfIVAz9rv0ZqsyLJzvRLynhztu3b52t+b7RRrzqn/R/A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB5832

On 25/11/26 18:23, Aneesh Kumar K.V wrote:
> Jason Gunthorpe <jgg@ziepe.ca> writes:
> 
>> On Tue, Nov 24, 2026 at 11:11:49AM +1100, Alexey Kardashevskiy wrote:
>>> On 23/11/26 19:33, Aneesh Kumar K.V (Arm) wrote:
>>>> From: Dan Williams <dan.j.williams@intel.com>
>>>>
>>>> The first attempt at an ABI for this failed to account for naming
>>>> collisions across host bridges:
>>>>
>>>> Commit a4438f06b1db ("PCI/TSM: Report active IDE streams")
>>>>
>>>> Revive this ABI with a per host bridge link that appears at first stream
>>>> creation for a given host bridge and disappears after the last stream is
>>>> removed.
>>>>
>>>> For systems with many host bridge objects it allows:
>>>>
>>>>       ls /sys/class/tsm/tsmN/pci*/stream*
>>>>
>>>> ...to find all the host bridges with active streams without first iterating
>>>> over all host bridges. Yilun notes that is handy to have this short cut [1]
>>>> and from an administrator perspective it helps with inventory for
>>>> constrained stream resources.
>>>>
>>>> Link: http://lore.kernel.org/aXLtILY85oMU5qlb@yilunxu-OptiPlex-7050 [1]
>>>> Reviewed-by: Xu Yilun <yilun.xu@linux.intel.com>
>>>> Signed-off-by: Dan Williams <dan.j.williams@intel.com>
>>>> Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
>>>> ---
>>>>    Documentation/ABI/testing/sysfs-class-tsm | 13 ++++
>>>>    drivers/pci/ide.c                         |  4 +
>>>>    drivers/virt/coco/tsm-core.c              | 95 +++++++++++++++++++++++
>>>
>>> I'll take to the tsm tree, thanks!
>>
>> Lets not take any new sysfs APIs please. These all need a careful
>> thing and we are not having a good history right now on any of these.
>>
>> I'm not even sure what this is supposed to be for, is it debugging?
> 
> 
> I think this helps users identify active IDE streams and determine how
> many secure streams remain available on the host bridge. I would not
> classify it as a debugging-only aid.
> 
> A sample output for a toplogy given below
> # lspci -t
> -[0000:00]-+-01.0-[01]--+-00.0
>             |            \-00.1
>             +-02.0-[02]----00.0
>             \-03.0-[03]----00.0


"sudo pciutils/lspci -vvs 0000:e1:00.0" prints IDs (for example ID0) in:

SelectiveIDE#0 Ctl: En+ XT- NPR- PR- CPL- PCRC- CFG- HdrEnc=no Alg='AES-GCM-256-96b' TC0 TeeLim+ ID0 Default


should be enough to get the picture of streams. I have a silly script for that:

https://github.com/AMDESE/linux-kvm/commit/d2f2e4780b427222003c9b6d4ec2772a53bef87e

So the sysfs is cure but not necessary and I'd think ctlv will report some of that at some point later on. Thanks,

> #
> 
> # pwd
> /sys/class/tsm/tsm0/pci0000:00
> # ls
> 0000:00:01.0  0000:00:03.0              pci_bus  stream0.0.0  trust_policy
> 0000:00:02.0  available_secure_streams  power    trust        uevent
> # cat available_secure_streams
> 255
> # ls -al stream0.0.0
> lrwxrwxrwx 1 root root 0 Jan  1 00:48 stream0.0.0 -> 0000:00:02.0/0000:02:00.0
> #
> 
> Here, I have set up an IDE stream with 0000:02:00.0.
> 
> The previous discussion cited in the cover letter indicated a need for
> this because the number of streams available at the host bridge level is
> limited.
> 
> -aneesh

-- 
Alexey

