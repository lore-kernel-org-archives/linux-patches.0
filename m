Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.57
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796755465;
	b=B2fKzWsZx8RN/3ngrMNpPxn8yIm/gJz9I8P1Bw1beVS09qCOlZR4BLDoLkRRX5aLb9rM
	 CAlH8Y2ehBM6SidEvUuFegRVnSAB+4+HEkzvD72FMaNQyG+ZyTJacN5hDRL8jOyHjg//j
	 pB/Vp5vzim9zgGOYp5tMqqsoQLqocCIhredyr1t9JTfRJfiVCt/aquQXwDfLPmPdqXAwW
	 gmC8qcM2BUrXQ5gMYV0IbHvr9jlqZgM9mcgN7+PkBxufzfcc/ITK45ha9/1E00xUB+Yo2
	 nsC0+Y1ziaEwjEutiEAyhOROoWV/+4q5xk3qqkcsJohXkA7wHfqTZDZEUUz0umyigSg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755465;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=enWnt1DiPcyrdtxjHMcqNTBo1eTFiN66R10pQYQ38zQ=;
	b=0LOTRWc/aG0WKmXDSdyNNu6ewLc+DHZ+9hy5CDLlJAY87uPGVORqlmprraO8jUXJD7sP
	 jBO/+HbdnI7pl55mlNDmp2r6fLIuC0o6TOvd+fSqeDj03Se0JCLRv2Iwc1HUfviCKMaDZ
	 16yyoMtIBkW5i+U/z+QsnvPRcwyoxOjqj4KI4gfZhIBJE0QSESWZ04EuewaDGIFW1NZgR
	 LZcz2pnD9DdnfK/C96UKuVJ2ezawtjJB95fBYQXfW48jJ0tGv4LjKCYlj6cTMszlQJyU6
	 Ug+fVSl9DPwnhNgOqoMHjuq21Jrs6zOoFk7jVs9R015BWgEXWd4y9++F8eSHxvRtRXA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Sc1xd3mX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.57
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011057.outbound.protection.outlook.com [52.101.52.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A67A6606A33E;
	Tue,  8 Dec 2026 18:44:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A67A6606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Sc1xd3mX
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DcmkXJwC3DXgoA/bz/4ckQZPX9cqnjWqafqOcga/N/DE7ELMR1FAscZ8ieQtK9nlQS/NGFro2+v0NPsmd3W07op0/urDw/4PgFTt6eLm7DuGGnn0jsIi+1kU7enDD2nG3FNPGCyC01OUViW64OSeYdRn4dVq6WDS4wUS47BLadzUtIGWXQzV3e9b08wlWP3s1JHsUoH0FGQvXyC8VKUn66OftoXC75+UNxGwnmEI59AUuCLnUUVE07K5AcDLFa4ao/HQKeytEnO49fsaajft6dxVi7KYZARpP6N34/PLPmyxEWpWpsVq3Gab2jLUGyWijTO4Q5vvibQ7PUc7dTY2wg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=enWnt1DiPcyrdtxjHMcqNTBo1eTFiN66R10pQYQ38zQ=;
 b=E1IFQrRKogrK+JiBkvtfAhV3E2e2FsABo9z4He3pF7B1NuyKBBT5pNNyaDEyeCk4Lp2n2cGppaq7vsXGbKESEMpeXwShOYy8sbHI3c/PWpzNsmFKRv7f5ktHdCfU00kKYAti9Hfch9wkQsxAx7Btmk9K1OSMIROzH4N5Uw/GAIWLw0ESYhb2QabCswMAYF5b9zsgJNHrRZ5flUwHGI6aKidqE2woah8zuwbVQAfq03ZlSwNdN1N0uBftTQ/HdOoH4+EbtoZDAojJWASN30yNaSQndU5el/WvtwIko+VL9LWsGInS+NP5pjHDZ30eXoYud5w6jHFPrYjWAJtXG5WgHA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=enWnt1DiPcyrdtxjHMcqNTBo1eTFiN66R10pQYQ38zQ=;
 b=Sc1xd3mXBVWBAaay+J62ly0H7ySyb7h+stP6HW5gJOuerTiGAvg+ydIO8njbwS2pA+OOOYqHCAbT5xXoLOb6oObICwh0mZui7KxhDvTvTjve4maVjlL0QxyvSujF7DjFYe5YkCVFdRb1Xw+hOaYm/c92KcnARlZYp3hcCjPigZCzpjqV7dJJopPH/7ey5EU6o3krMYy5aF0nq0C/jnknE2VVxJz5rnU7qWFFh8fOtRlSGFaFc8kax/0tJV/DbYyiNpUswIanbbC3VerBTMCMQgD1WoRpdhca2nHSEIkvK6VmWja4JJ18B1gNjyLQ0HsCoSfj8E9LB2p8fvIwWFPlTQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by DM4PR12MB6109.namprd12.prod.outlook.com
 (2603:10b6:8:ae::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 18:44:16 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 18:44:15 +0000
Date: Tue, 8 Dec 2026 14:44:14 -0400
From: Jason Gunthorpe <jgg@nvidia.com>
To: Borislav Petkov <bp@alien8.de>
Cc: Tom Lendacky <thomas.lendacky@amd.com>,
	Michael Roth <michael.roth@amd.com>,
	Alexey Kardashevskiy <aik@amd.com>,
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>, Kiryl Shutsemau <kas@kernel.org>,
	kvm@vger.kernel.org, linux-coco@lists.linux.dev,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	Lukas Wunner <lukas@wunner.de>, Ingo Molnar <mingo@redhat.com>,
	Randy Dunlap <rdunlap@infradead.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>,
	Shuah Khan <shuah@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Thomas Gleixner <tglx@kernel.org>, x86@kernel.org,
	Jiri Pirko <jiri@resnulli.us>, patches@lists.linux.dev,
	Yeoreum Yun <yeoreum.yun@arm.com>
Subject: Re: [PATCH tsm 4/4] attestation: Move AMD SEV Guest tsm_report driver
Message-ID: <20261208184414.GF139675@nvidia.com>
References: <0-v1-56c8df81fd64+16c-att_start_jgg@nvidia.com>
 <4-v1-56c8df81fd64+16c-att_start_jgg@nvidia.com>
 <20261201030553.GIaw45kbbzhKzVJ1gr@fat_crate.local>
 <20261201130704.GE114472@nvidia.com>
 <20261208155029.GA945960@nvidia.com>
 <007400f5-e6fe-4bee-9b12-269d63eb2e13@amd.com>
 <20261208173750.GE139675@nvidia.com>
 <9102896A-A288-484A-9246-9762526C01AD@alien8.de>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <9102896A-A288-484A-9246-9762526C01AD@alien8.de>
X-ClientProxiedBy: YT3PR01CA0070.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:84::18) To CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12)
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|DM4PR12MB6109:EE_
X-MS-Office365-Filtering-Correlation-Id: ac12b831-8189-4898-ffeb-08df555b4287
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|366016|1800799024|23010399003|376014|261022105027099003|10067099003|56012099006|261021135927099003|261028144727099003|261026121527099003|261022075727099003|261026140227099003|22082099003|18002099003|11063799006|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info:
	yLZMbgdtqtFKLK6XuN8HtiTfvV4PMSHHlLs2CMSPzKp0V0NdzO7GTggDTmzb9efzerNIGi7M+5ebzFr6z+hHqOIl8V8YxE33Rq7Q8afvT3DEMxzyKv8hlNSJhWsOzU1ElvOcJpsPCpgy0KXv0gUcbmx+spWBB25YjvQVbiF97D8Sadzi6zMUcHrptmuvwvMfruZx0+l8h5p+Tf0TZ4XvSzKZd3W94gsDV0bqFFoy5kR71Hu1Yk7168ItF4aF3aNB+LwpI4aN3qUAJliyIZk8nvXDYpDWkqzXhAhW4b3DzXiMXKDgTSgk+b0HnSDuLRpSw2vcrYLy25liTuJI6+8td/yDisQXIciEnDnk3nA3W/m7FKI6usmcprKQJiOSWOuPcpBR9uBasHTw80T51M30GMBX6MrnlHWRi6MZbSpbhijHRB/om60SbhtOISGp/4qZgQ8Wtt3OgxrZp7M81a3tpeI61l+xDfgoU38NRg/ZkxXvUgqa4Jki2eukpjLAgjJGJOnVIi5Dxguck1t7MmHf0vw2IroYHAr2fxO35VOb1h4DE9qnTiPng990BloG22UCVkjcRouEq4YdMsMOuDHIdRs7XzTR+pHzPynj9+myfoHDLrVZECZMZ34pLFw+9w4PScr4wdw05/gPlXaf5nr9864bIqvhpXPZ3vI8ocIZttk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(366016)(1800799024)(23010399003)(376014)(261022105027099003)(10067099003)(56012099006)(261021135927099003)(261028144727099003)(261026121527099003)(261022075727099003)(261026140227099003)(22082099003)(18002099003)(11063799006)(4143699003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?8hN3Bw8FgOSOcOGOohUq0oH5+Pma5N1+1nPKqymDBqlSIS0gPvcOka7Waghx?=
 =?us-ascii?Q?U7r7dxPw8I6zHatvoaYFlWPR38leMfg0jD/t9QfafWh+QHQpv1K3iVi+P/GX?=
 =?us-ascii?Q?Tex5oiWbJnKPwNzxaK5V8cam6UhoOSLEUgmffCyQMSQEgdl2I6meA1LJ5DXU?=
 =?us-ascii?Q?WgBCkfeNtnedqoodcRTlufYs1iAa6lu1BfZAdaH7u6uMprVMF5uh7GaE7Mn2?=
 =?us-ascii?Q?fSykCUg1D6+yTD3Il0+CgkSglEfB0DOcuzsE0zcy4vGXgPX/onuIsuC0y10m?=
 =?us-ascii?Q?ZeSUXq0dtDpbveXG5mLeZqE2VEfI+O+DAlfeV+rqUUBSzefJde0ltqjKgCgx?=
 =?us-ascii?Q?IbgkCEbSC3+JUZyaNa8bEAbvUtHNZ3u3bDj/a4JT0lPGiCCT/Af6I/hqM0FI?=
 =?us-ascii?Q?gkq+R733g49igfzDqxs54Fd6y+E4D01i90Fb+HTYlMdYnsbzwFoqpTKCLxVZ?=
 =?us-ascii?Q?JAq2QNypUE0D58hWED7le7v+R4Qq3vRRGfLjpSYTeNti7YiBvG4RoHvslO0Q?=
 =?us-ascii?Q?Md/IkAy3vgsagae+AsKvjhcqGAGJ51uKrhlHrM2jEYvH2zw+iLt9Xl1CPWFv?=
 =?us-ascii?Q?eKii57Pe1eOHcmc0y+SKJIKkTrmhz23+7b6ceWTJwAyYddE+bkTslQZv0QV7?=
 =?us-ascii?Q?JsBE5tUOrGrK0SBHxYEbKn1ZfnqJSo/6mQCiOhi5wuiS5eRMwElUH76ImbAL?=
 =?us-ascii?Q?Re8uW3Tmhm/74ylJKoGsK1CByND1DDrrKQxA4yWDLamA1kiX4TwGIeM7Z/+T?=
 =?us-ascii?Q?+yQi5EnctC9GN4ZLJbb1MAK4faqqKhNbqwVLRmLfudUc2j7XBR8xqbr4NocD?=
 =?us-ascii?Q?0DbaDaWnlgsRDp5MA2Pwbq/DBJS8lGOzx5q1+kUt+3sz7YrPrRrC0xCOzFs3?=
 =?us-ascii?Q?uuhYAaeynvxd7McXl1fIjmMQ8PTsTKexljRM+BX2UAxv1iIMGw/KQDRRHHhQ?=
 =?us-ascii?Q?X7zu5vZs9cmJSQ2pkYOBgJTYmmI3sPClILE4EILJ1S2H0YtXNJVZyGpLWV91?=
 =?us-ascii?Q?MYxAYCPoOs++H7P5FUbiUtJAhscYeo2cEZCyty+hag3zHDnC3KCzZz7KVJ2v?=
 =?us-ascii?Q?NnZpKVJbBOLqLqujYML1Q6kKiqDKowkvF1h8uuCAGswJTlJpAGlEL3JEoy/k?=
 =?us-ascii?Q?bz8k61WhzTE5OihkYldX8LTDIR+fy/ByxkJnAl1POdE8MBZrtNRT03wrRU3x?=
 =?us-ascii?Q?HQb1EP+I6cTJoTAU+4hjx1u1xWYqqqBzteKalrBm8VnDCjrIve57hsDtVWeS?=
 =?us-ascii?Q?eGrgzOmNfgd2h904hDMNx41lPWXscaw0YWcN7CLWtaPwIwxu62Z3YQ/u/Fpp?=
 =?us-ascii?Q?2488uOD4FDcvCUTj7vIiXG53P/3C/wR4ZN1+ZZuatXvaSaTf5hjtSE6Ah5dC?=
 =?us-ascii?Q?oEmAl6hLeu2KpiFwRvC5OCLAUAnG0Qr9Itzd8p2xMcTwVUQQeAJtqX+oXmdI?=
 =?us-ascii?Q?aaYtRkcjKTNYNFDgTM1uudBLvZKeHrbgwu943S1sYPQnhycVL9jBxsuMS6DN?=
 =?us-ascii?Q?wUH8cV5m6GvI5FHufV+IIwAXaMSrrLMkMfCvfHam9rQ3JhLaj+7J6xC0hLAl?=
 =?us-ascii?Q?KDq+A7bYX9X7F1ClA65U9EEvuJam0yoYAr5VPTaato+F6VbuNIs80BmESUd/?=
 =?us-ascii?Q?ASyMNZoTXsGD9WSi09efAWGyqRIdp4W8mwwGUF3zSM65pVulN5EP96IAxJk/?=
 =?us-ascii?Q?tf3VJ5Vzday9cSzV1DKOfZu19BT3p5DlE8RY1lrW8c1/Elej?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ac12b831-8189-4898-ffeb-08df555b4287
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 18:44:15.7413
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Jo/JQYGFJ2lWzdLt1r08xrDsmwlGH1XS9iX6R4U17bsVH2hDBgFmwXZMLV/RCB+/
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB6109

On Tue, Dec 08, 2026 at 05:56:51PM +0000, Borislav Petkov wrote:

> >AMD should have never created modules parameters for something dynamic
> >like this for exactly this reason, BTW.
> 
> No, AMD should've used its crystal ball to figure out that Jason
> will want to move that driver at some point and then code for the
> future.

AMD shouldn't have done this:

 +Communication between an SEV guest and the SEV firmware in the AMD Secure
 +Processor (ASP, aka PSP) is protected by a VM Platform Communication Key
 +(VMPCK). By default, the sev-guest driver uses the VMPCK associated with the
 +VM Privilege Level (VMPL) at which the guest is running. Should this key be
 +wiped by the sev-guest driver (see the driver for reasons why a VMPCK can be
 +wiped), a different key can be used by reloading the sev-guest driver and
                                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
 +specifying the desired key using the vmpck_id module parameter.

It is obviously insane to make a uAPI that says 'if the kernel had an
error reload the module and increment this secret module parameter by
one, but you only get to do it a few times!'

This is so completely unusable, I have a strong feeling this is just a
debugging aide and we shouldn't be pretending it is stable uAPI.

Hence the question.

Jason
