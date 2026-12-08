Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.67
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796698334;
	b=toYzPfEnvgwF6045Igpf36WMD4UPydv/AeuVq6Hwa1GIwsDHJnR1aIEDT905EeurfXHK
	 +v+ExBvBCnKzli+waHkVb7byaXJJZYXpQ9J/+NXpK+bPT6k5Usm2F1CehuxTyRnSgIhBG
	 7bEP+wvb4C/xNm7soO/EwkPYITLXGKgybvg1w1wP5DgYIUhjWqNtCizoSziQNj8K6yEqj
	 ch+O5dvX8swKSOZFwNIgTN0ygEc41K/8S2kVWhuH2+fWE8b2R/oon9awDondmfdMsBEvv
	 jdGSeCltnWFbLEbNSOibmyA/aU4xgv+IXOjvqc7iVdm04rjDRXg3N+CwnskosAymz8w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796698334;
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
	bh=kWD9G3aA5NOCt/7UGvAbRdGCS+0nPaw35ZzlQZ6F9Kc=;
	b=JBcs6SKcwFMbAwbRKcKWAzoWa08L/IN2x3s6ZHaad8PPWSPmp+2QNBOx9USGEWL3Aclp
	 CGIhZiuS5rvpVWgcfkL/2AIlQhi7o+euReC8S8e33rGtEith6u5gPI9JzL8X76v7rFx7/
	 nEAQ/zmLoRcZumap0wRO/0IRKmZEPKO/Kj7ZKFedZz2c3EfZqLuniHnazNs3c1gnqw1Az
	 jzsHqVNqjkOFWbNNoQzJSbD9HA92szBshexybgSWSLVYls5l79h0dWD1y5k72lJ9ETccg
	 MURJY126rVY50fBsV2liZKMbpfXb2g/AuyOcP0lkXpdYc89fSbj59jCiylY+4ddu9kQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=5aYt2KkE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.67
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012067.outbound.protection.outlook.com [52.101.48.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 045AF606A333;
	Tue,  8 Dec 2026 02:52:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 045AF606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=5aYt2KkE
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=t/tdlZVnMBC6cxkXoQjbTWZSTQPvOSEQp7BQV9VOtD5yqX00Tw7wXZ10KgcaLQ86jsm0pdvFf4nsOAi4KTwwlo3JSFjDIWbV+DfkYqot8phuoaNUjSqL0slPHFkVG4uVgQist3P7sxRJWo4Jf1tWOuEBvnEYqM4N4vebe16UkiVHdsPyOiqyZ3yJ5WFXWatCt8ZSV4cT7YPwuD4pKrQPIzjR5axCJfQuk/yY8gEk6gtf+WMyV+QG190bJnmgIOeSf/IminKbeYJrG/zPYLk13ZczZVIkgZmDXoJnbTMUkCAcVJfC6/K0Vz/BXXqygh04kcHrH0MZl0J1o3ujPtRxJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kWD9G3aA5NOCt/7UGvAbRdGCS+0nPaw35ZzlQZ6F9Kc=;
 b=Gvrc8j3l3NTc7Qch9aXVCIE0TuhKKZtBXLlKDA4SDknjQiLXpK77hIxqErxfZDi+5aOn6dW6g4VPXnj52mzLYs0WUIadk72G26QpMHyG8O4c+bQxjDX9TSQnb2Ur32KOmo/etUlrZNW8k07IWueZL1N+71G6w+lg6w98x/LF9fWEop18zyo6OTd9o2ZMIRU4DeFo87ZZmWifC2BormFOz9GX9h0LPPF3+yPtExKhoAAdrLIAhHft7gS7fZ7QiJOjmf7d/CmJcAcsizbdP2rJPGuNoJiDCzhkwidNV26ltblET651gTlyjXKxrdeABCj3TCUzivxbL5sF/T4hZba2qA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kWD9G3aA5NOCt/7UGvAbRdGCS+0nPaw35ZzlQZ6F9Kc=;
 b=5aYt2KkEwwAtyPSKDYnEPUpNvdpKpqZq1LAZU4Yw4+esQRQoVTD6Doi23cine/ibJqpF4U3yEBuBi4rVIEsEpXrbiJhk6N0EsteKVfSN0qeY0SGOP7nVEEDTjBINgdnF94QUoI2YndzYCnV7xjg38EVOGI/egZqenVneP+OvfKU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 (2603:10b6:806:4db::10) by MW3PR12MB4347.namprd12.prod.outlook.com
 (2603:10b6:303:2e::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 02:52:10 +0000
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3]) by SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3%6]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 02:52:10 +0000
Message-ID: <fb363146-6261-4c1c-86cc-37cc41e209df@amd.com>
Date: Tue, 8 Dec 2026 13:52:02 +1100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 08/10] PCI/TSM: Add sysfs lock and unlock for
 guest-assigned devices
To: Jason Gunthorpe <jgg@ziepe.ca>
Cc: "Reshetova, Elena" <elena.reshetova@intel.com>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
 "linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>,
 Dan Williams <djbw@kernel.org>, Leon Romanovsky <leon@kernel.org>,
 Bjorn Helgaas <bhelgaas@google.com>,
 Jonathan Cameron <jonathan.cameron@huawei.com>,
 Xu Yilun <yilun.xu@linux.intel.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 "Rafael J . Wysocki" <rafael@kernel.org>, Steven Price
 <steven.price@arm.com>, Suzuki K Poulose <suzuki.poulose@arm.com>,
 Lukas Wunner <lukas@wunner.de>, Ashish Kalra <ashish.kalra@amd.com>,
 Tom Lendacky <thomas.lendacky@amd.com>,
 Herbert Xu <herbert@gondor.apana.org.au>,
 "driver-core@lists.linux.dev" <driver-core@lists.linux.dev>,
 "linux-pci@vger.kernel.org" <linux-pci@vger.kernel.org>,
 "kvm@vger.kernel.org" <kvm@vger.kernel.org>,
 "patches@lists.linux.dev" <patches@lists.linux.dev>
References: <20261123083337.2731019-1-aneesh.kumar@kernel.org>
 <20261123083337.2731019-9-aneesh.kumar@kernel.org>
 <20261123152738.GF179082@ziepe.ca> <yq5ao6bd9tb5.fsf@kernel.org>
 <DS4PPFA84FA90FCA130DC05201B99F39CE9E74E2@DS4PPFA84FA90FC.namprd11.prod.outlook.com>
 <20261201133245.GE1856591@ziepe.ca>
 <0a5cd563-bcc3-49df-aca5-9f0765990a45@amd.com>
 <20261207135024.GN1074888@ziepe.ca>
From: Alexey Kardashevskiy <aik@amd.com>
Content-Language: en-US
In-Reply-To: <20261207135024.GN1074888@ziepe.ca>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SYYP282CA0008.AUSP282.PROD.OUTLOOK.COM
 (2603:10c6:10:b4::18) To SA1PR12MB999228.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA1PR12MB999228:EE_|MW3PR12MB4347:EE_
X-MS-Office365-Filtering-Correlation-Id: 61a96806-6fb7-432f-2fb3-08df54d64122
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|7416014|366016|23010399003|22082099003|18002099003|10067099003|261102123227099003|56012099006|261022115727099003|261026121527099003|261021121427099003|261009223027099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	HmIRiGz3HLGlQ5r81CEqmuseSNDNyOwfgglmtprk6aWwxmULEY1CqhdJVT9TgHC5PxeLZwJUndF3PE+RM1bZXsPkp6b7wfmMsKe4bias2T8XITT9N8eMuOEziYppooYzimdYpdRojlX1+2/T1OKU5x7rGRVEwUmy7Z9z7dHyWAGYOC12Dk+mRb4rGiA5LVgr3CJvmSo4OSXNHpJahuy6KxSj90+d32nQ1HTJ8RD2eOxx+4oHrZC9cgseJ1uGN7y4AMgAdcQcXdvdROfg/bwcPMrM+WXhzoecT2OsdTUiY9vp4RW6Qd7ZfDcVyd/mWmYLfPBgA896SzblUY3nomUWIdQWhaE6W6qkBt/OKUeKVfYbgdjCI9H1q+kP75kZPnGtQm+1QIM+7LWXoGljranpz5voE9gU2cmT0qYaqQNSZNk+cgbeIwD7TUygbmhOo5lTJ9Mbq3W027mallpc56S3JtOgrUj+WjiDezjOrjgfAn0XJRWXbSAuS0Ih7hYdWyMV1WfS0Ulm9zK+IGtgb5MOjV6yJdjwavrgun76nl2a6ziINGE5MIE9SIXd2G4PtsppGZHaH+q5LLK/4STochozdCCd9TkVS9emw0yBuv4N+SN7wR9S62704q+w2vhk6fxv0Ka4j8GHCBdP9Dt6+hOfc+VEeI//ydURAGwIX98XfZ4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR12MB999228.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(7416014)(366016)(23010399003)(22082099003)(18002099003)(10067099003)(261102123227099003)(56012099006)(261022115727099003)(261026121527099003)(261021121427099003)(261009223027099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?T2xPZmd1SFVUY3QyVjJSMVhsRW5nd2s3VWRSMDZBdlYwM2t6UnFKeWROTnpa?=
 =?utf-8?B?MDN0bDhpRGhINHRIWGtQL2pmSGFpMzJXY0dPZk9GNUVoYlpyRDB2VnZvenk0?=
 =?utf-8?B?SzBwQjY2ZXY1M05PSndjcXFGS3NpMXh4ZWhZb1EzSEczcXROTVFrUGpYNWV2?=
 =?utf-8?B?TlB1Z0ptS3BkS1BtdVdoUjlhQVpEM1pyajBGTStsV2hFSndtTG05cWhHd0Zx?=
 =?utf-8?B?OWpYU3YxYUZIZjRhWkJraUJ3dUV6eVAwSSt0RjEzOHBDL2p1elMxbXVsR0cv?=
 =?utf-8?B?dUdBMS92WGd3QUZORWRBemhYOGI4STlNNk4rWkNrNVVwSy9qRGlBZjYzTmI0?=
 =?utf-8?B?QWhwQ1BOOEhmVkZlS3A3NHJ3YzdNcWNYSXRnN1BYWUYxcXZXa2ZFZkwyTEdw?=
 =?utf-8?B?U3o1bWNNc2VtcC9xck1Ma0laMDFFb3UrVGwrVWNNeTFQdCttQ2Z3enhpeVZ0?=
 =?utf-8?B?TDBnZGJKcWxGalNHN0MrMzQwKzZaSE9OOXNsbGd1RDNUMW8rRUwybnM4ZUNw?=
 =?utf-8?B?bFBBb2pkTjJmWURLdnkvZFZWcTN2MTZ5UDBCUHNpN3psS1NhWHBXakR6dHZp?=
 =?utf-8?B?V3Z3bHhGVDZEWXR5YnV3N2VSbW1yc1Qya1RtNlhqVUt4cGI5RzZKYUhlbUFD?=
 =?utf-8?B?cHpqMVVCeEFaN2R4dUd0Z0ZhbXMvdTBiRW5PVGp5cXg5cEs5OHNVK1AyRHJU?=
 =?utf-8?B?R21mS0hEQVlPSFgyc29vSm9VRklLNXQ4Q1dPc1RBVENsdUwrQTViV20yL1dD?=
 =?utf-8?B?UFNHWGdQcmd1OGtmYk85ek00Q0tLaVAyM1pLbWJZa2xnY0NPdzI0TTAza3M5?=
 =?utf-8?B?TWNlVmRTUmVWdnR4Rk1zc2ZFL2J4YWFubVpzZkp1bWExb2ljWUtsRE5mSVcw?=
 =?utf-8?B?b282K0o1Y3Y0NE5ackRqL09MQ1NZMWYzWW1mMHdrdVpaWUNPQ0ZRMWxZQjBx?=
 =?utf-8?B?K1NaT2VyS3V3TE9wRUFWZDBITjZMdTJhMU5LRXpSYk5ENmRZcEZyeHVvMnVk?=
 =?utf-8?B?NUtRMjJIZzZYYnc3VVRUUDY5NW1FTjRVbnVhUGZDVTFnRGU2Y1N3eUR0OUQ3?=
 =?utf-8?B?N25SSXpBTzR3ekxCRXlQckRuclFiOGdscW9lSlFpUzRwdGVMS0xmT1UzeUdP?=
 =?utf-8?B?SDFkRkdUT29SS1llbW5XS0JWQmxJRXdEWWhrMWYzUzVqbWs1Y2hJcTJNWEph?=
 =?utf-8?B?REtMNmVGV1RORG1PYXZHcGRFWjdKVDJpamljWHU5eFBmQ3N6STREUHppOUFo?=
 =?utf-8?B?TVo5RzN1NktjdTM0dXg0cE5iN0p4L285QjBvU2I0VGZLSjFnRysvdTVma2M1?=
 =?utf-8?B?SXFQbU1id2lGc3BHck9oUnVodCthUmJaYXU2U2ZnQTBvRE8ybFBJRmdmcGVp?=
 =?utf-8?B?eXQwM3BUQlRJT3FnUHp0a0toWUZpb0VmcktxRUZ4VUh1TWFxODhkZlNua2lz?=
 =?utf-8?B?MmNTWmJSaitiU21Ia3VnN1pIUG9FbUpzbS8wRURIeUVoTHpPMlNxQytYUlp0?=
 =?utf-8?B?KytPbGZ3QU1oUE9uZEYyemVqVzQrdnpaaEc5S29Ib01qT1plVVhlZ2theVpR?=
 =?utf-8?B?NFo3eFVXN1MvK05nSEtOMk5mL0paUVlsbm9jbXJmKzRjdlFROHE3ZWtaWDFh?=
 =?utf-8?B?bGU2TGVYUGJNQ01yNEVXWVR1YW1tcnQ4c0VLaHM4NTlsZ3E1NnhzWjdNNGhS?=
 =?utf-8?B?dnBuUElxZ0F4UjI1K05INGpaM2xRVEdoTU5qSnp1L3p5TU83aTU1czBqdkZs?=
 =?utf-8?B?ZXJZeDNma3RtaTQ3UXBmeDNWSDRXZjV2eEkyTEZ5LzMrRkx5TW5CL1orWkk0?=
 =?utf-8?B?eURwTE1wV1Y1MVJ0M3VUdlB3MVdHYzh5SFFPS2FNSkVrWHk4NWozeEhCTDM1?=
 =?utf-8?B?WjNKaWFuRFdzSTU2UlViOHhLdEV0SlcyRERQcHFhcllpa2VibTc3NnF5USs4?=
 =?utf-8?B?U0dYQUp6N2NIdU9aaXIyaDMyQXJTVEJaNVp6OTRTcWNDNEpKcUpXWXhxQkRk?=
 =?utf-8?B?ZHVxTVo4aGZZL3NTZUN5RHF5TUZiVHJXa2JpOE1ndG1ERHBNZm9WNG1lL01J?=
 =?utf-8?B?Uy8wOE9uTWF3UHRYL2FIUjgvd1R0S2d0T2tHbW5FYUtZeFJxanQ5dlRqUjd1?=
 =?utf-8?B?NWxDajAwcWNzZ2RVRDY1YzFoVjBTOThjdllpaW9RYnArb0M5UVdMak9MZllE?=
 =?utf-8?B?Sys4VG5ITmJhRmg0VFdkWWRYbFVKUFR2UXpSSDZpaElWZ0dBVXphcjdLdHdC?=
 =?utf-8?B?bUJuMlVoZDFuOU5sNnViMWJ4eE9sL3N1LzlJb29vdVZPUktkNVQ1aUx4R3R1?=
 =?utf-8?Q?JH5uFTGDlCcJ7vIAGU?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 61a96806-6fb7-432f-2fb3-08df54d64122
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB999228.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 02:52:10.3531
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: eecHlRjxmXB59WbvoCmPZvK/2ga9d5xemzh3Letx1HikaveH70v8PczDSmVG6btpeSvxSte16Axb322Ai9019Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW3PR12MB4347

On 8/12/26 00:50, Jason Gunthorpe wrote:
> On Mon, Dec 07, 2026 at 03:52:34PM +1100, Alexey Kardashevskiy wrote:
>> On 2/12/26 00:32, Jason Gunthorpe wrote:
>>> On Mon, Nov 30, 2026 at 04:18:28PM +0000, Reshetova, Elena wrote:
>>>
>>>> I have a question on this:
>>>> "Independent host audit must not change guest-visible
>>>> data; current CCA has no separate host-audit measurement operation."
>>>>
>>>> TDX is the same, i.e. there is a single command on the host to collect
>>>> measurements from the device with a supplied nonce
>>>> (RMI_VDEV_GET_MEASUREMENTS in your case, TDH.SPDM.MNG
>>>> (GET_MEASUREMENTS) in our case).
>>>
>>> TDX is not quite the same, RMI_VDEV_GET_MEASUREMENTS requires a realm
>>> to exist before you can even call it, so it is impossible for the host
>>> to get measurements at all. This is obviously broken and ARM will fix
>>> it.
>>>
>>> TDX at least doesn't seem to have that limitation, but it does have
>>> the issue that the TDH.SPDM.MNG always changes guest visible
>>> information.
>>>
>>> So the TSM driver must block the host from calling TDH.SPDM.MNG once
>>> an iommufd vdevice exists, to prevent guest corruption. Intel should
>>> correct this so they can have full host audit as well. I imagine this
>>> will just be some simple ERRNO return.
>>>
>>> AMD seems to be similar to Intel.
>>
>> This "similar" confuses me. On AMD, the host calls the PSP for
>> measurement for itself and for a guest (and there is an additional
>> guest request for the digest), nonce is generated by whoever wants
>> the measurements, I will need to take care of a race (because it is
>> 2 requests to the PSP) but other that that - host + guest or 2
>> guests - the measurements fetching works the same so existance of
>> vdevice cannot be a blocker.
>>
>> So, a silly question: what is that exact guest visible information
>> which corrupts the guest if the HV reads the measurements and
>> changes that?
> 
> AMD has two messages to transfer the information.
> 
> The decrypted 'guest to host' operation to read the interface report
> bytes itself.

Right. Which the host handles by asking the psp for the blob.

> The encrypted TIO_MSG_TDI_INFO which carries CERTS_DIGEST,
> MEAS_DIGEST, INTERFACE_REPORT_DIGEST
> 
> You cannot allow any host operation under /dev/attestationX to modify
> the three digests in TIO_MSG_TDI_INFO. It is the exact same issue TDX
> has.>
> Given the guest can legally issue TIO_MSG_TDI_INFO at any time, there
> is no locking way to fix this.

It is multiple guests talking to the PSP with their own measurements nonces => multiple vdevices => the HV will have to do some locking. And if it does so, then it can lock itself out of get_measurements if a guest request is in flight.


> Since TIO_MSG_TDI_INFO can only be issued by a guest, you would enable
> the blocking of /dev/attestationX when a vdevice is created, meaning a
> guest is going to be using TDI_INFO and now the host is disallowed to
> do any operations that mutate those digests.

> The FW fix is trivial, just provide a bit to not update the digests
> that the host can use.
> 
> Jason

-- 
Alexey

