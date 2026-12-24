Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798109798;
	b=4sfglL91zxjD8okcUR4kLR7kxC9GTfbz501xDlS7kMbgkDLF3DsF+FPrjJc6BfGfaS7v
	 zROr91CX27x7mlTWttYLDPXSU/gfuCv6S7EXcK1Jgr4hZIKfubyC2KTfY8H8juM2dyiQa
	 eaL5E225HKcDpezXturaYmaOb9g6TZNppJxByd9OtOwfq7SdnSr6j92OS79BAgqVl8bIn
	 ftXT0kEutzBuTLj2hHCVJro0T9UCnqY6ElVjynyYQnVrd0g8MZKjYmumUBLJSpTQ4JuRf
	 XL+Ac7hqH7TLuc0qI9ZuQDOXAsIM3uJSwwMCWK12f8fWFsa1NF6WrclwqKJSj8CSLLg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798109798;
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
	bh=Q1s9xAsQkuNIPrHlc13m3E6ht0s8tlqhWPLYbM29CWQ=;
	b=ZcrPs+sttbcWHuEhgk+O4d1vW2TLs0WR40cf2KQ3Mcexj2qpnw0zP/MOfGDnDfESIAZq
	 wuAm3GXSiM4OV99kjWvkKO/MPEjc+X+Yg0dbCduXeZQuTYhhzrdMy8qTeIerRYIi5jSAL
	 nkVWFqtEGNlqJ06oo5KFJgwyxrhcVKWsIezL6YUGKpV55ZGnYvGrkm/prdSbl7UU8A9jg
	 /YJESUknJphvydBz3tF3UASGyRA9IO3B0XyM2oGrl5jTq/OOZZxvYU95efd9bG3y7pcVO
	 HHLJhxq/ZKdj7JYGZW4TXAgCviyMTOTocS4hstq0Hs7J26aCPNcGPAyRHnS3CRotcoA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=MXaIcYOI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.47
Received: from CY7PR03CU001.outbound.protection.outlook.com (mail-westcentralusazon11010047.outbound.protection.outlook.com [40.93.198.47])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB126606A31F;
	Thu, 24 Dec 2026 10:56:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB126606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=MXaIcYOI
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ke2vn7Bb0H4WJJGCZiorGtCunrvOp0g39ptHSuclK7t+1t5hQM2ffzfGpn2Wjek27zIoKVPdF3OXyoBpPcvi/Y65VZYWPEmkHVcqg2VOVUEwpvqs5a7m5ClVpnxpDQQb78UXmbW79JHrItoD414EKC9ZNRis4e9O+GNVfveqHqa4lZ931SWhZnzQLhz0+By4CkRhk+TD2mBw4d8/Quu6tCIAurXfmw2SHjxOQkSO7a423p/y9NMgJvoSHdLv1JpEDa3ngmP08Iqjo0e9v41eTZh1PzKyvgOBvcaweeqDKHGjPZLfh1MM3+WJM+uR9ogVUtycKsTjib73Kxz3xxgsgA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Q1s9xAsQkuNIPrHlc13m3E6ht0s8tlqhWPLYbM29CWQ=;
 b=ytaI7TMmUvkx4fYPWzwaoHJv8Qu3V8Lae8J6WazkYIXa+240j6M9GIl+QxCTIRu7QSQJ6P5Ecae+PrCFNhYxBfa8MjXUOrukVPvG9y1O6oB5fJSY9XqE3DVIxaCNjyQ5JeVenYD0ofjaNhnk63NIUG5xT+bAHItfNdBC43b4IerL8RAhLtYcVDHD6W20k+Q6o9g5UcwCRxpeC4RnMvdfuE7sx6aWT/l7G8auJi8TSPHkCD0p82umS2GoTs+PHObtKCZCEsqjERBcHatFeHMPY9UOuTbYpJFItzBTG+cjj85kbW+flZcfIxiKLNx0g00mSbvHvIQRvltNvMN9RWyCkg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Q1s9xAsQkuNIPrHlc13m3E6ht0s8tlqhWPLYbM29CWQ=;
 b=MXaIcYOIVC6UhyKEIJNjrHkel5kKe2VeCohbGpP9R3aRDIapKe1kurXArhD56DRnObSvfK919TOEyyjo/o5NDzLTsEMP9VB6u1Dn8jSiKdvx8dkufFMTjAnWRaXTdjzHQanmFANNoKVHwaoE3CWUlD4PHKIeud9fQuNan0LMbds=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 (2603:10b6:806:4db::10) by DM4PR12MB5769.namprd12.prod.outlook.com
 (2603:10b6:8:60::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Thu, 24 Dec
 2026 10:56:34 +0000
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3]) by SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3%4]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 10:56:34 +0000
Message-ID: <058b95d8-ecc1-470a-b2d9-348fded226ea@amd.com>
Date: Thu, 24 Dec 2026 21:56:25 +1100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 08/10] PCI/TSM: Add sysfs lock and unlock for
 guest-assigned devices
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
 Jiri Pirko <jiri@nvidia.com>
References: <20261123083337.2731019-1-aneesh.kumar@kernel.org>
 <20261123083337.2731019-9-aneesh.kumar@kernel.org>
 <20261123152738.GF179082@ziepe.ca>
 <7994ee73-84b6-49b2-9ec1-9693dff84dfc@amd.com> <yq5amrpv437f.fsf@kernel.org>
 <cb42aae9-86e5-4b51-9e3f-1dd65dc94f1a@amd.com> <yq5a5wwj3qwj.fsf@kernel.org>
From: Alexey Kardashevskiy <aik@amd.com>
Content-Language: en-US
In-Reply-To: <yq5a5wwj3qwj.fsf@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SY5PR01CA0119.ausprd01.prod.outlook.com
 (2603:10c6:10:246::15) To SA1PR12MB999228.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA1PR12MB999228:EE_|DM4PR12MB5769:EE_
X-MS-Office365-Filtering-Correlation-Id: 28a43a1e-8b4e-4ba7-6605-08df61ac92e9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|366016|7416014|1800799024|23010399003|376014|11063799006|5023799004|56012099006|4143699003|6133799003|3023799007|18002099003|22082099003|261102123227099003|261028144727099003|261026121527099003|261009223027099003|261022105027099003|261026140227099003|10067099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	NhvClXlGdD2zCnJDFhMrfLxVQdnrHWYLPjk6suB3kMPJnofXwRw/OKKUOztzG1yrQ9XtukSYuoAPErWmlRpf8z/tW0KHSDSR91tBN5XjKwVNmji+Unz9+CuhT8Ueq2rZ0TLTycNGEDtcnP+VrdNpENZOQNgGzK65ijMLo7fQj0veP5o6vaGfrAhgFbbpxQoRxHOXQnOyisKKoke/EFZV6NHG4zjZTYrx+DEic789FahL+GqNfyJmOxpjvxVRYmsHE31ue7/2VIg+s2xFpcxBYkpCnUqvW4iZKy5CCAcLgCjHBwqt5tfQK0e5+C1gFNvhxNK9biAovdl8WOkM5ynVUqwEKJzwGoh/ImogEUzESxQZYlAF7K1nulKm1Dt7wUKfhziZX13zkOyx6ZHqtkL97koyU8swTz8GwQ0OeFntRkboC61R87TWpLczDpHIVshbfOPEHt/4krjX3GESih23CPcMIP0LwiYW6V50RUIBzVUy+55yueCBthPmRlSblvWepFuHWfZb0ZPbXecz3UjWYbXrRidhe6m4wI1b0WsuxWbiGLBZXhkml6W34LHvA+gowUv42S+E7VyNgQVCI1ew0f8mQjNA/D/1gbuoxEkqyvLjudlYSp21wy/BQnlk93kHNprAdeF+QYvLeICMhZmE9hGCVuAQKcvDovHDIarvLCg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR12MB999228.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(366016)(7416014)(1800799024)(23010399003)(376014)(11063799006)(5023799004)(56012099006)(4143699003)(6133799003)(3023799007)(18002099003)(22082099003)(261102123227099003)(261028144727099003)(261026121527099003)(261009223027099003)(261022105027099003)(261026140227099003)(10067099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?b1M5UFVCemZUbTJsVHRqbGxWMjRaRjV3dnp6L2o3SUsxRCtucnZjYmNNYnc1?=
 =?utf-8?B?Tktnc250VXUya0NoaVR6S3RvWkRiUWhaUmdBR1RnVlUrblpxdzlhbmVqZGxO?=
 =?utf-8?B?bFc5YWlRUHg5aXNrWC9WaFFObE1BeCtqNks5QnRqckNGekNIck9UbUxjbml2?=
 =?utf-8?B?L1NIbzcrSjJZRk83T2U3YmJ6NndpRktHaXV3QW8rZ240cUcvd0J1MjJuQWZv?=
 =?utf-8?B?VmVybGVRbEQvUm10dU1GcWVDWTA3UURpK3ZCNXJ5WHF4aFh5RElxSG44UitZ?=
 =?utf-8?B?WWtKRlV4QlY4c1J4T3liK2dUdFJUeU1tRTZsRGUvaXc5Rm1ST09wdEJxR0Zp?=
 =?utf-8?B?TzBwWHJ6c1l0NGswM3ZLZDZuSktoNjllRkhiZ3h0WkJkblR5eWYxa2NYSE5S?=
 =?utf-8?B?aXdxYlcxeTZMWFcyb2U5S0hxOUpZUmZzZUpLZUI0YUFybVlNRndnT0UvQ2Rw?=
 =?utf-8?B?YWFsc1VPZU5CUGkyWUJaUnRhTVVjV3pnbkl0K2pZYlB3ajZabXlkbkpPZDhJ?=
 =?utf-8?B?aDRMaElzNS9YWkFMNVhOMHp5ZEJhQ0VZclZzUWt5elZGZTl6RG13bC9sUE13?=
 =?utf-8?B?NVdPdTFnZWprZFFNRm9rV0hpQ0s5YnpiU1UvM1ZVZE5ldVhzVTV1MHkreDFm?=
 =?utf-8?B?Q1hTZVlxZ2hUaVBCNWRxV3FPbHZtcll1TG1kL2ZjT29KWS9kZDRqQkFoVC9G?=
 =?utf-8?B?UjQ4WVRHQzJXOGZVVzFBeHRJRVJ6WTlRZWM3KzdBNHpkUkRNSVhlVEFFVFpX?=
 =?utf-8?B?M042TGp5WHMzUWlrbU96dU8zdy9IUEdDejAxN0VDL0I2TmZZK1M1ZDFieVlm?=
 =?utf-8?B?clU0QWxMT1RTY0pDUXBrR3NUclZnaFk0ZUpJbFJuc0JzQVRJd2ozWThtY1FZ?=
 =?utf-8?B?RDBkNFJlQm9RL3hEaW8yWW9FL3lsUEdGbURKdDNkcXdaMEd1VDRkd0F2dlNy?=
 =?utf-8?B?Y0NsQUMzQTkxRXRaL1Z6WlNqZVhXays5eUNidWZvdjVqUXRyU05wdldhZ0xY?=
 =?utf-8?B?V0NUTDcxMVpDQklHOWhwWUhiRDBTS1VpbzBkdlprcWYyVUNuUzVTYmlVNm1T?=
 =?utf-8?B?QXJNbGFwNHBsbnpRbnpIOC8xTXpCWm9hVTk4U2FWb1dTbFgwVnhkUk16dlBr?=
 =?utf-8?B?UzFXd1ZCTXl2R0FTVkdLZFRZNi9xVjZpOGpGSk1xQmE3U2ozeGpnTkR4SmVy?=
 =?utf-8?B?R0hWNm1pc2tJc2pRVVRrNUY0bXlMTmllNDFoUmxvSiswNzhwRWhsa2EySjli?=
 =?utf-8?B?T1ZHOU5VNVBycERhOGkxRlhqS0c5c3hva0ZMTzBhcU1oY0dXMlFTVzZwZmto?=
 =?utf-8?B?TDlhS3ZLVHhtam5RdW5TOHR0RktRdlV6VXpERGMvZlM3cXpRTWJXNU8zT2dV?=
 =?utf-8?B?dSsxTWpHcDlTZXI4SXJPOSs5eXBYNVBSMjFBbkU5enVHdS9LMC82aGhKeVoy?=
 =?utf-8?B?RXdoOTJtNUprSGNnNGNvenBwU2tuNEFjUy85T3NHendtdmJjSTNZVEk0NWNq?=
 =?utf-8?B?NzRIbno2SDExVlBmSFR4T2ZWbnZiOHJpa1NYNDdlY25TalhtRFNLOGhFaEM3?=
 =?utf-8?B?WW84aVpKTk5NQ2h4cy9GUjdwWWpyRkZ5cURPb0wrWkJTcCtBam9nMVdEZnVJ?=
 =?utf-8?B?VGd6emhiWDhTcjk2TTdGNlVjc3FWNnl5U3NscTk3TEhjT2pBNk9qcHkyZEdz?=
 =?utf-8?B?cHdUMXBPYTVuL3h6TU1xdTIzaEdiWllRREVYaHhzZUNCWkxFek5GQit4aTY5?=
 =?utf-8?B?Y3FaNldzSXVnVUp5YUZnSVZZZXpCTDRRSHYxM0ZjTVB0bkVIRlBlMElZRk9B?=
 =?utf-8?B?ZW9UN1JMdEtRZzVDdlduZmh6Slo3bE1oNnppUmppUytwNlQxN3h6QUtGbm9X?=
 =?utf-8?B?cmNRSFRFODJaUU82aHBKbVd2KzRKOGFHUHV2REwxU0dER2E0Mkdvb2pXOHpR?=
 =?utf-8?B?SjhFOVUzc3ZuZXdlTHVKNDA3WGxKUHJPTm1vbDRibjFCMmpuaXllTGRDeWxm?=
 =?utf-8?B?ZlhJWHVkM09zTnFKanBuaThOR1V2MW91VW11YWNnTlByV3VKNWRoRnRDRjRr?=
 =?utf-8?B?OW9YeHY1RnA0Qk1Oek4rTEZDaGNYQ0ZPQWhGOWtIS2VxcFZ2WWtlampoQ0FM?=
 =?utf-8?B?NUlLdzFRdmZoeVl0M09KSHo5d2huM2RwSG5jL3pyaGdmZTk3QWJVeWVwcUZv?=
 =?utf-8?B?UHd1YWRtZnBiSE9uTnJ1UkxFSjJPVjFWYmp0QzYxblpCbnJtaEtaWEROeUt5?=
 =?utf-8?B?UmZtV0RnQktjNEliYVlEZWhabTB6R2Q4a1E4ZW84UGxUSVJGVWFZMWdIVDhP?=
 =?utf-8?B?d29XblQySllsaGZxZnJLM3ByTk5qTDBMdCszTmhTTk1kbE02cU1Vdz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 28a43a1e-8b4e-4ba7-6605-08df61ac92e9
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB999228.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 10:56:33.9681
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: dtxTgz0YhuZDBvcMbULlt5K8vAcoSbEF67suw+0/43O4XNc5yU1fEcC6XiqDhbS2Dx6JOkE02vRvs5Srlna10Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB5769

On 24/12/26 21:38, Aneesh Kumar K.V wrote:
> Alexey Kardashevskiy <aik@amd.com> writes:
> 
>> On 24/12/26 17:12, Aneesh Kumar K.V wrote:
>>> Alexey Kardashevskiy <aik@amd.com> writes:
>>>
>>>> On 24/11/26 02:27, Jason Gunthorpe wrote:
>>>>> On Mon, Nov 23, 2026 at 02:03:35PM +0530, Aneesh Kumar K.V (Arm) wrote:
>>>>>> A confidential guest needs to lock a PCI device before collecting and
>>>>>> verifying evidence about it. Userspace also needs a way to unlock the
>>>>>> device after use or when verification fails.
>>>>>>
>>>>>> Add tsm/lock and tsm/unlock sysfs attributes for TSM drivers
>>>>>> implementing devsec_ops. Writing a TSM device name to tsm/lock calls its
>>>>>> lock callback. Unlock calls the matching driver's unlock callback
>>>>>
>>>>> I thought we agreed not to do this in sysfs as we worked through the
>>>>> SPDM stuff?
>>>>
>>>> About this one. I am looking for a place to report the current TDI state, in both host and guest.
>>>>
>>>> sysfs? We are moving away from that.
>>>>
>>>> ctlv? What would the ctlv call look like? Unlike evidence-get, I want
>>>> that to trigger a request to the device to know the actual status.
>>>>
>>>
>>>
>>> Below is the SPDM state changes with my series on the host and guest.
>>> After each operation, I query the state using:
>>
>>>
>>> ./ctlvctl/ctlvctl --spec-dir=./ctlvctl/specs --output-json exec attestation/attestation0 spdm-get
>>>
>>
>>
>> It is not the live device state from GET_DEVICE_INTERFACE_STATE, it is
>> what ctlv managed to do but a malicious HV could tell the PSP to
>> bind/unbind/whatever, bypassing ctlv. Say, how to make spdm-get notice
>> the device is in the ERROR state right now? Thanks,
>>
> 
> We can map the device state to spdm-state. The spdm-get command
> invokes the CCA-specific attestation callback,

What does this callback do? Can it read only the TDISP state (which is not really SPDM but TDISP)?

> which could query the
> device state and return the corresponding spdm-state value.
> 
> I have something like:
> 
> int ctlv_attestation_spdm_spdm_get_action(struct ctlv *ctlv,
> 		struct ctlv_op_ctx *ctx, const struct ctlv_cursor *request,
> 		struct ctlv_cursor *reply)

Where is this from? I have a different version of this.

> {
> 	struct attestation_spdm *spdm = spdm_from_ctlv(ctlv);
> 	unsigned int state = spdm->state;
> 	int ret;
> 
> 	lockdep_assert_held(&spdm->att.lock);
> 
> 	if (spdm->has_device_session_id && spdm->state != SPDM_FAILED &&
> 	    spdm->ops->get_state) {
> 		ret = spdm->ops->get_state(spdm, &state);
> 		if (ret)
> 			return ret;
> 
> 		if (spdm_session_invalidated(state)) {
> 			attestation_spdm_data_clear(&spdm->data);
> 			spdm->has_device_session_id = false;
> 		}
> 
> 		spdm->state = state;
> 	}
> 
> 	return spdm_connection_put(spdm, reply,
> 				   CTLV_ATTESTATION_SPDM_T_SPDM_GET_SPDM);
> }
> 
> -aneesh

-- 
Alexey

