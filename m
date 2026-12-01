Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.35
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796089551;
	b=c919e3aLXtL/JOpmHbFANQFY9mv0WQsaLuGY0k0j3MwqvbvwX79N2XLXCARBT/Uu+roB
	 yccG+G1qhbL/6TztjhxxlfwjVsDxWlK7XcAJxgcu0J0+sPQ0ujmcKlr6pfrSK42qhnlvI
	 UJRyJZs2w9bgg1JF/QSXESZ2tuAz3cwd7VKNUfo5TU9KlOM6Nf18SR7wBUS8Sgo7CzgQr
	 pOsr/pTfKEkHWfOLIeez2/yMEcuSQNYTRefVWfdfXloJeRIDjpIzAjcMw+MhO+I0vWjYp
	 ZJVmJc65+vOfe8obn+84AdaJ1qzulsyzsp1U+W/O14OaOzqDRsPs4zQq1VJ7Gf6Yhbg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796089551;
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
	bh=dtF0AxTyTwzfrGq04dRWapFjDp0U5dNe4EGhWRAAYVg=;
	b=oOoe/v5FxnQLqhL5EfhcWq7lxozRDtfaDislS4oBctbFc8YgTrFW5+rgfJf8luo7QK5J
	 4DfnDvOzqo8e6XPC1HoyznbmpZPhqP4jlAFnyDRARUvzs3mZB6V8F83iZc0ZDWqJ9+QPS
	 +4gpsbNlYquBOIyvsyaBsph+aTF82GRxWy4GKY3jFBO2YeIEAHyARzDjoOTFysJPGIXDD
	 jhkFJw8YLmNwqzEgM1UzF/mw66rO+PRN3OHLoiDOpeoHY3DZkO+vlXtY+k7JEdPkjE3HQ
	 MpPR0ey5ssVvCphq5/aLnzyikZAIZcTUMOEZjnmJREv9V1coaeRWSgBmLAgxrHgQa9A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b="RWh/1vI9";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.35
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013035.outbound.protection.outlook.com [40.93.201.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50F31606A320;
	Tue,  1 Dec 2026 01:45:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50F31606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=RWh/1vI9
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lT0Mf729hwkNWus45k8+rvE8oT2j9vx6JMZcGJRtJeo0S8DzhbxCbDboIzl8CSG9jpw+98F4Qr30O5COIAkLuL6V2V0wAzWSRGSQrpLT1KZk3VrjyI5RjXYB/ACfNNfuyDZnLxxaiCIJm9GEkgmSpAftFa+sGEEMjWuCfu81ZAHCsdM6zGexmOooEGKD9bhDkGwRXOygyZ6+Rod4xVuQAGLapmsMT2wL6tIr/WoUXIZE32oMW4F1JhZkw8mR9gr6G5RZKKfnoS1kMV9ZdLcrrceAfSTJ6WZFsIGqPxu6CnGyzWQ0UbMkxe1Pbik5HaSG2KAy/N7rX93I9o5I3IpXGw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dtF0AxTyTwzfrGq04dRWapFjDp0U5dNe4EGhWRAAYVg=;
 b=LycrCqbCLSi+5oZ5swklZlOYlb0NvAQqKyzjQFuCZp8wg8iMf0PRGuAucMihmojp4cJGW+LthMAqEOuL5aiGe+s6wKqxSd6d2c3cPXHfho3JGqXk3ytUjXGKXYqe+uY0cpzD94dEZG8s3bcmGODtwUJJrg3dG7PMs+Yb1DCQPLigQhWlGMWISB9ZxXgEYkkgpY+AQ5+lIwHlhWAq89eFjNS0iRxm/4+hegsu6EQqRDdPy8DMFHHTN6xwbf/AsEhy/ygITpVAGyvOswY6zMoNWGVbQtljZrwuN1/yO3tJeBlNa1Iff7ReJq1uTebZ2U8zjk8zQy4s4hr6bDD+yqHPLQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dtF0AxTyTwzfrGq04dRWapFjDp0U5dNe4EGhWRAAYVg=;
 b=RWh/1vI9gYjzKeGP8yzHGBHIxup0TJZYtdX5yIEjQawwyLlkLlfJFb8fuMe5J02hft7c1Xhw8QoWqYmGtcU42bIKlk2rumuXGTXMb5ptqA8pd/Hyhd1nlznIPzPf9gFnlITxtJA2KUnDnfWicuin8Er+6u1w9ExKUpMeBO3azFE=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 (2603:10b6:806:4db::10) by PH8PR12MB7376.namprd12.prod.outlook.com
 (2603:10b6:510:214::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 01:45:44 +0000
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3]) by SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3%6]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 01:45:44 +0000
Message-ID: <976a20b1-9e40-4cff-ba70-5c58c98a340d@amd.com>
Date: Tue, 1 Dec 2026 12:45:37 +1100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 02/10] coco: tsm: Register the TSM class before device
 drivers
To: Jason Gunthorpe <jgg@ziepe.ca>
Cc: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>,
 linux-coco@lists.linux.dev, Dan Williams <djbw@kernel.org>,
 Leon Romanovsky <leon@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
 Jonathan Cameron <jonathan.cameron@huawei.com>,
 Xu Yilun <yilun.xu@linux.intel.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 "Rafael J . Wysocki" <rafael@kernel.org>, Steven Price
 <steven.price@arm.com>, Suzuki K Poulose <suzuki.poulose@arm.com>,
 Lukas Wunner <lukas@wunner.de>, Ashish Kalra <ashish.kalra@amd.com>,
 Tom Lendacky <thomas.lendacky@amd.com>,
 Herbert Xu <herbert@gondor.apana.org.au>, driver-core@lists.linux.dev,
 linux-pci@vger.kernel.org, kvm@vger.kernel.org, patches@lists.linux.dev
References: <20261123083337.2731019-1-aneesh.kumar@kernel.org>
 <20261123083337.2731019-3-aneesh.kumar@kernel.org>
 <20261123152903.GG179082@ziepe.ca>
 <9f92f7ed-5198-45aa-9cef-515ccbf98398@amd.com>
 <20261124170754.GB114530@ziepe.ca>
 <17ee3598-9cc3-45d8-b068-31fafa06268a@amd.com>
 <20261125141722.GB246011@ziepe.ca>
From: Alexey Kardashevskiy <aik@amd.com>
Content-Language: en-US
In-Reply-To: <20261125141722.GB246011@ziepe.ca>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SY0PR01CA0009.ausprd01.prod.outlook.com
 (2603:10c6:10:1bb::10) To SA1PR12MB999228.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA1PR12MB999228:EE_|PH8PR12MB7376:EE_
X-MS-Office365-Filtering-Correlation-Id: 042a798b-ed01-4d8c-c282-08df4f4cd07f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|23010399003|366016|1800799024|4143699003|11063799006|261009223027099003|261009220027099003|261009223327099003|261009221227099003|22082099003|18002099003|261009221727099003|10067099003|56012099006|261102130727099003|261022075727099003|261026140227099003|261028144727099003|261026121527099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	JHBiDqs1WaamMWye+u2SowcFVxOlpqXMlMmvGcOU4dlrhfWsEi48NxzDu46qHVdefQQd4k0fzpVbjlL//XUZQB9x5060u1/0pQOlyj0LIa5z973VRexpcXi3z9e3ddRLX4Qase+/a97SWXSwrerPIXXasrnyJJHaHnd+gxfSxn597MQ3PTpUfCyf/oU0XTV6snVnsD0FSiyHAv2SY2OFs9T1xP0zqYBgz2boSHSwrv2DyGU5CMFoCuXfZ1X2FWXfJtTHABrNF/CHzBOzIbizn1mMPcKjWCVQjb+LapIxy7DwenRVLXFYheBdoVhdWRjhZpnKyX1tRmJ5aXicd/uahdd88go1DyeXZxMcXXuKPxWAncw0H/SzD3rA9maRQFT7+lY5syOWGMRWdzWpLSieI+G9NCRrfVwzs7UPoozCg+6vh6GZY2TG9LXrRIy5F1aUa1jaY1YxWv1bBxKQ8qI92XCAefSgN6IWGe2Vt5845raA6tIbWgNCEZ/LVPYuZB1U9Zuw9wQ6uGnBFri1ZXjP30vjCZQ0Zn/w42AxnDpVIIr2+OrL65CCr9lBh8klR/bPfU5Ip8yGW2CdjxZPIm07NYoXijUvfTf6EjkvTZojh+BEc2i7cqTSm/JGOLPqxbn4XdsQS49a5v+BjREqy5MNUmaWTT2231n/9l1CAFB0/Jo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR12MB999228.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(23010399003)(366016)(1800799024)(4143699003)(11063799006)(261009223027099003)(261009220027099003)(261009223327099003)(261009221227099003)(22082099003)(18002099003)(261009221727099003)(10067099003)(56012099006)(261102130727099003)(261022075727099003)(261026140227099003)(261028144727099003)(261026121527099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?cUdxL0w2dmtFbnhwZXI2SHhxblFlQkdXK0laOE1RWDVLTUxRV2VaOUpFSm50?=
 =?utf-8?B?Yit5U1VkRTZLMjVhTFhCTkIrMTFWVkN1SU41QS8vUlFEaDJSWTBuUG83UUJY?=
 =?utf-8?B?MVMweVRvRTV4TnBIV1p4U1k3WkNkQjRoc1g3Qmozb1ZEOFhVVVhDMUlSQ3dG?=
 =?utf-8?B?TERGNmtHaysyVG0zNGdTRzhkQVJaQ3gwblJUTGhDbEh3Y1c1SHV4MzRuS2F0?=
 =?utf-8?B?ZlErNHhjZFFCN05WaTIwTWxwK1VzVEdlVGpXTFVrakRsSkZ0WkhtVVR0eXRM?=
 =?utf-8?B?dWZXQjEzcm9Gd3c3TmNjUmxrcXh4a2J0NVBDNVhYZjhEdi9lY25qVkdPRTlI?=
 =?utf-8?B?ZzJIWEdJMzBMOFlQdkNSSXRVREpGT0dOQVFoYlJiZWJGbG4vWHJpbHhRb3Nv?=
 =?utf-8?B?RmtuVitORGNzc0hiZHdyVFNKWmtuTEFWUnI3TWo5YWJ1YS9sSmg2Rm1kK2J2?=
 =?utf-8?B?V0cwNDliYUthNEcyVExiOTArRGV4N2lkWmVFOWx1djdZU0FnVnkzM0lUeHNh?=
 =?utf-8?B?djlzZEc5VEcvSUFRSmZCcWVsV091a0tkTktEQ0tLRGlzRWZNRjh0MEdiMmR2?=
 =?utf-8?B?d2JMaE92SGpzMFA0Z0hTa092Qi81MG9EUVBMd3VOQklCN29JNElFL2lyeEpj?=
 =?utf-8?B?ektHdUhhdHZYWUxSOHR5ZVp0MDVTRXJzVis0OVE0YnBnbVc4bElKbUZTQ0c3?=
 =?utf-8?B?SnMxY0dQd1BCNHFvSUFjQnhDd2NqREpodzVtS3U4OGE1L04xTi90aXd3SnFi?=
 =?utf-8?B?bHNydEpXOTRQUnhIbmErRjRnNk42Y0ZISitkTmNzZXVDUVJnaTVrbS9sUnBS?=
 =?utf-8?B?RHg2WlFlcVVDT3VTaFY0aEhnSGVmdkZFR3FnR3hJTXB4QjZNYkxqMzhOTzR4?=
 =?utf-8?B?UWN2S0VxcXRxYjQ2VHU5U0FlS1paaG9VRnJCWitMTTU4UTV4cG5vOTVxcndV?=
 =?utf-8?B?QkxzRUNGWHB5UVhGVEcwL3oycUt1MDdPQXVsVGZ4VXlQNDMwd2NKT2NMYVVl?=
 =?utf-8?B?UWdXYnlSa2dweG1WZ3ZIYXhkRURCcUZkUmtqbUM2ajRxT0lnNXFpOW9IZjd4?=
 =?utf-8?B?dVFwVkNEYkZLTFRsWXJHRlpkTWQrOUlqM1BMNXFFVVRDalhFNXB4WHJCbzd6?=
 =?utf-8?B?U3dvZndYSFRNT3RwaXFMbmhWQUtEWjVOcjN5VXdIeFlpbTZoK1NBdXU3QUF1?=
 =?utf-8?B?WVBJRXpWdUx3YVBHcmZIc2V0VWZMS2VnWHFaZ2VDakNPSUtieFBUVkg2T3NT?=
 =?utf-8?B?NUE5b3BvNlAxbHc2ZXVMVFc4cytUMmlFQUhZV1pmTEZtWHdkZHZZaGluNDlJ?=
 =?utf-8?B?T2Q0c1A4M1B0YXRzTW9uMHcxYmYwVC9JTnhFOUMvOU54bzBPQU5pcDRBTmE1?=
 =?utf-8?B?eG1WZGxWYVRPMmUvcDk0TzRYRFVscmp3U0lZSU9VODd5eHluaWRteDlCdGNl?=
 =?utf-8?B?ZTMzNTY5V2pCRkNiZDBqdDViY0dMdVA1b3UwNzRrOFlnRG5YeTE5ZnROZVBu?=
 =?utf-8?B?SHhLWGRUZXdLQU1qRk8zUUhHbWZldnJyNVl0NVdNQ0Z0K3c5R0VlcXQ3MjVT?=
 =?utf-8?B?ZWRMRk1yVDlWQTlNVllJQmQ4VmM3L3dpa0l6QzhYZndnYjdaL2lsR2xPMDhs?=
 =?utf-8?B?THhMSGFSWUlnR2IvNk96WlRVYk1YWGtXQ2V4RHpCNGlHRHRNRWdDVUwxUmFR?=
 =?utf-8?B?WldSY2NmaFVCMXkzWGRkbG1FZEQyK0VzTHhzbzQ0UkJ4Z3VnbkI0V3V5RlFs?=
 =?utf-8?B?WkZRSm9ocEtENUFocWlOQkxqYnFmeWNYUHpoQnhreXd3end2RW0rWHl4L2Nl?=
 =?utf-8?B?SnA0enczZzZWazg4YVhHNFJnV2RtekZKQmk2anowVGNHQ1FzWU0wWFpiK29w?=
 =?utf-8?B?OFRBb2NLaHV5UExlbkFnaDREakxjeml0VnZsSUR6TGs0QVpxRUtxWE51R2JT?=
 =?utf-8?B?STlTdlMxYWpMSGdRTHR0VGlIdjVTbmt4ZXhpdXhncGNlV05od1NKVGxpYnpU?=
 =?utf-8?B?WnpNZ25sWW5XNVRKdTQwbUJLN295Ym5oTHFMMVBtV2ZFS29wT0cxOXJKTEJo?=
 =?utf-8?B?YjcvUlQ0TmJVTnN2eWJpOEd0bEF6MTZkWFJmaGphd096Y3VJTC9nMFlFZnVD?=
 =?utf-8?B?cUU3aWh5NCs2cEJyQWNIVmhKaFQ2Y1VwWXZjdkRPVzQ3aWFGU1BpMDMzbWg5?=
 =?utf-8?B?THpiSHJQN2FzQXFJRGRkNEtjWk8yYWJMK1dSMXYwRDVqaC84bWttMGRuOWRs?=
 =?utf-8?B?UHg1dTJNSlh5OG5Jdm1GQTJVcTczS1BSbzkzQ1cxVnFvNDVyaXFXUzNZa1di?=
 =?utf-8?Q?s59GabT9e33oIGKiJQ?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 042a798b-ed01-4d8c-c282-08df4f4cd07f
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB999228.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 01:45:44.5160
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: aDIS55sjvn2WfAs5GK/g8B5gkSr/BLBI/kpkCNCxVEsmtqwwx1xWLCvZJsYng00fsEmZpWGIr/Atbn5T3Jx9nQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB7376

On 26/11/26 01:17, Jason Gunthorpe wrote:
> On Wed, Nov 25, 2026 at 02:34:38PM +1100, Alexey Kardashevskiy wrote:
>> On 25/11/26 04:07, Jason Gunthorpe wrote:
>>> On Tue, Nov 24, 2026 at 11:40:16AM +1100, Alexey Kardashevskiy wrote:
>>>> On 24/11/26 02:29, Jason Gunthorpe wrote:
>>>>> On Mon, Nov 23, 2026 at 02:03:29PM +0530, Aneesh Kumar K.V (Arm) wrote:
>>>>>> Register the built-in TSM class with subsys_initcall() so it exists
>>>>>> before a platform TSM driver probes, independently of object link order.
>>>>>> CONFIG_TSM is boolean; remove the unused module exit path.
>>>>>
>>>>> Why isn't it modular? This is going to force alot of stuff to be
>>>>> non-modular.
>>>>
>>>> The TSM core registers a class. The platform TSM drivers register
>>>> TSM devices of that class. If a platform module loads before the TSM
>>>> code - the class is not registered yet so it fails. We could either
>>>> teach modprobe or have dependencies in the module or do this:
>>>
>>> I understand that and Aneesh's patch is fine to solve that problem.
>>>
>>> I'm asking why it isn't modular. They don't conflict, using
>>> subsys_initcall works just fine as a module.
>>
>> it "works" because it is module_init() in include/linux/module.h:
>>
>> #ifndef MODULE
>> #else /* MODULE */
>> [...]
>> #define subsys_initcall(fn)             module_init(fn)
>>
>> and then the dependency problem again. Do I miss something?
> 
> What have you done to make that a "dependency problem"
> 
> The module loader chases the symbol graph and orders the module_init
> calls based on a depth first ordering of the graph.
> 
> How do you get things out of order in that world?
I tried again now and I stand corrected.

PCI_TSM is built in (drivers/pci/tsm.c) and is using the drivers/virt/coco/tsm-core.c's exports (in C terms, these are not even EXPORT_SYMBOL_GPL) - tsm_get, tsm_trylock_registration.


-- 
Alexey

