Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796656687;
	b=jOITLUPmLNXDv/yiBRpjrjGbyrz+6BQWrlvU09V9RGZ2Yhvep1zOHMdROH3+mkjj4vhH
	 JSbyXaUccwaKb38DD+8whR1BVMnG8KWDdM2MQMwmcCR5Dx79hKMXYQmo7Gm4hqU0Mli8R
	 rXHPep5wLXiSjZF5ruKIsaiJKQPIqZ//zLn5ldIEFuHSZz2OrASA9sNgZobmesBNLp1TZ
	 N5/ij9vsaT+NdHclHK2/P9yCTUWLDL3tp/KTtY+rjShy6VyiXBgfZsmLrNA5kiIeBGami
	 d6PuCnZWnJUiXpyTktN3wAV5rtOLg9H8iXxA0Xm1Yac1SAs4xDIIjWF0K1MGhIm4GCA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796656687;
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
	bh=Nga5NTkBN28sEvDgf4jbNt+KQX6E5BOoxzCP13xN/5M=;
	b=hN0Lz7Sa5l/w4h33d7LMGlRxWACKlqQmX9dCEK7zUvTSUzvoXEPc/cQeKMFk/jgjP3aN
	 7rydLhFSAG/PTkCQLtwEAnZIjsD6nU8bPEPTdUQkyKcaH2JXLc30ygJURon3G0/eUkNbP
	 tiEtYvQPsnTWzUOjFKNUaWH6AKH5yvI9hyqV/KVnaUdJ7XAIn5DFJ2V7vP/9BrYWqQ0Rv
	 FbTksJGlo2WZtD/9sy3rRW8NRnUUQric9Ig9wHdryBXZGTBgea788T8WveoVfCq/hoqqP
	 a5A2o6rana2B1fCY0HTOILULwc1ygxjIkogwNhsDV4qIyWIAH6PAzV0y9DQ6DhYUfaA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=WJ3dn0IJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.32
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010032.outbound.protection.outlook.com [52.101.61.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6EAA606A33D;
	Mon,  7 Dec 2026 15:18:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6EAA606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=WJ3dn0IJ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SUo5Iz/mGzlbdY+ZJRXib3QfjOZZhu+uKputyWy5odVCqtzjyarcoggaBFkK3wIV6TGPwPmCjmDu3hhmqwAvVQf00FvtktbUdBvBrC33Bnl72wL1bKS342/IMxPk0Ux7u+ZCeX9Gaj86Lrfy9ne/lRJM8Sgo/s1HssfAjmaC5s/hsgVJgr1Gh3bu1nDXyEy3p6xv4u+oZjpnscx8qhWUCyeQ/8QgRjL74oPm5bKj2fFAzhSRws2l6uhvW8gXKYrKlTFfT392NS6sDcdi32luzAv9QGzh9ITlAicd0S8rt9g36ojXUEDdSxLBclJSqT4tsoofBbWm1PKRkKwvxXa1Yw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Nga5NTkBN28sEvDgf4jbNt+KQX6E5BOoxzCP13xN/5M=;
 b=BuHUPYB2cHRhrfYo54BJI9F/8ADJ57KYom/0MexMZwXD3VRPk5LwiBmnzOtTw6/7iNY25cBgk2ekjsd58SJlkQaKaee0sGwfz0nP0gXaEVxt16mzwf/YhMZGlHK2efVXoujfAFaHLv+Hi4/AzH8V/HJwK0V1VmnibLQv2LKWK8ViiLIidBgJGk+vETrp2ZbmmhbYJUBLmKOdz7EMdJK1u72UBvtjz5k6eJ4oVKnVIOKnJlJMDSi7tX4d0ccLkR7yzoBwZoTv5e8Ftn3IiD+3ffgiCqdGYyEj3Qc9stBJJDJtVjvpDIqkpfFVHjLQb4ZsxGO+jodpAZH3GYuvrxRzFA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Nga5NTkBN28sEvDgf4jbNt+KQX6E5BOoxzCP13xN/5M=;
 b=WJ3dn0IJZPsaD6wV5nxfXy8Ajh3JSoPMUq+W5aeDgKZg96kCuk+IYqFk688o0k3ThgERzoVPqHpaE9mpLx1s5hkvNdcVUftCh5u4y04l/CfcpiJamKt1WislgNciiDb8VdHCSDkHXVIOomEI65/C0Bu5ZC2gb+WHo+6MijJoQSuJH/5l5TMBQJ+b91DMoKlmg7HocabyS5YVuM5VCIagkkhBatjt1ZZaCt5paVQNdMHQv3DJRZf48J2THGINNWm6JoO9f2EKEF1z+zRDhz2y6a/7iSZ8UieqhctdDFqVNGdZ2LwjNOq0Q4RhHot3HD86Q4kOnA9X9wRl3TavyuBIag==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by CY8PR12MB7434.namprd12.prod.outlook.com
 (2603:10b6:930:52::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Mon, 7 Dec
 2026 15:17:56 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 15:17:55 +0000
Date: Mon, 7 Dec 2026 11:17:53 -0400
From: Jason Gunthorpe <jgg@nvidia.com>
To: Nicolin Chen <nicolinc@nvidia.com>
Cc: iommu@lists.linux.dev, "Joerg Roedel (AMD)" <joro@8bytes.org>,
	Jean-Philippe Brucker <jpb@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	Robin Murphy <robin.murphy@arm.com>, Will Deacon <will@kernel.org>,
	David Matlack <dmatlack@google.com>,
	John Garry <john.garry@arm.com>,
	Pasha Tatashin <pasha.tatashin@soleen.com>, patches@lists.linux.dev,
	Pranjal Shrivastava <praan@google.com>,
	Samiullah Khawaja <skhawaja@google.com>,
	Mostafa Saleh <smostafa@google.com>
Subject: Re: [PATCH v3 07/13] iommupt/armv8: Add DBM support
Message-ID: <20261207151753.GC17448@nvidia.com>
References: <0-v3-97feb2edfbab+748d0a-iommupt_armv8_jgg@nvidia.com>
 <7-v3-97feb2edfbab+748d0a-iommupt_armv8_jgg@nvidia.com>
 <axIZr9pckXy4llBS@nvidia.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axIZr9pckXy4llBS@nvidia.com>
X-ClientProxiedBy: BY5PR13CA0022.namprd13.prod.outlook.com
 (2603:10b6:a03:180::41) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|CY8PR12MB7434:EE_
X-MS-Office365-Filtering-Correlation-Id: 20205c2d-5dc9-4125-cdf0-08df5475451f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|1800799024|23010399003|366016|4143699003|11063799006|18002099003|22082099003|56012099006|10067099003|261021135927099003|261009223027099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	2YdPVYA3QfJ7UbvHSJX98cIM2m1iKmry/JhsTl1xPogC1wCWygPH4w9VjwBeqlZVGHglbWGaP5NmEj2IFnyPU9RLAYbJzKfSm9jyMbVFhOg6N5wXK8gP8X07Tzood8obn2HlFHaJyuXzry9W9gmwXWRG0lTurPa2Msxb+yD3HiSGRt9R+z0li4GfvSMqexd0C/AyIS7ldIKp4d3/khdaZtPCndmiL0KXmLL4O1fRe2u+bWEGobaikv2Dkm7Crg9/0qQQV4fKWJl13wbqxnYM3n5InLtd2k+tCezob/h8BHeKFcqVYDztkjaYm/k6zPdmFaGSs0+RN5e1js+yT9CCnOMws0iweTiKm0FzQylZKZRBLrKLbA/P5ke3+D6xG5nKoIt9ah0jJ17oLJEy3Coa3uEdeFrgp4Y2enANW69smhqzNnGBzu1JCICiaRbU0ITfHIF/lxLDcmc8iHZ6T5c5pAEO4Qu9xzGWg82mhMs0DX6Px2muzB0NAM7jxwNHZjb/GZgLKbfLbAgxNQXw8HU5L+qazewqafgFT4XF7HqtaVuIBRWPhX2CqXcEREOmIiZ1XhCBsC9HNqwr6ny1ZjWYroD7TrYZztpVKF9QRlHI9uTKzoOfdP0TqXh1dzUCHvOtPzUTVT/M2kQOSRxgrZA2dew2CneSyUSHILxTNtV/nyI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(23010399003)(366016)(4143699003)(11063799006)(18002099003)(22082099003)(56012099006)(10067099003)(261021135927099003)(261009223027099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?ApK7pyK8ZLEt0tl1ha0ujolDdwFJ1xoECZ5+NhqSdyRDmTSo310+TLNeSR3M?=
 =?us-ascii?Q?g+TAGZr/20vl94bAEfeDrU/Q/fM+k6qzp1K316sbIRG4KZWOIZaoaTe2tZNM?=
 =?us-ascii?Q?qS0r8pDWo3Hh7k/UcBHAJimckOspo/HcA/0slBD8y+PUNdHxhqBCajGJTr/O?=
 =?us-ascii?Q?mi9wugh9XwJZeImYySfl5Dhoc1NGW4CnOH8CWxV4riIrT4VCiru2iPnKBce0?=
 =?us-ascii?Q?E/TGBUrrHMYc2tqplRvPd3svsgcaLH2YJ3icmTicyQufE8oYEMbXA8HxmNK6?=
 =?us-ascii?Q?hY/3OzR6HlZtXVRObdYB7lMWg1HXWcbBnc6mPlflVHmjOza7VVV/Tye7xQDS?=
 =?us-ascii?Q?Lm6klRQ+5tgJeMG/dJZnnK1eIKNHbBJzkzM6uPrhNF4+4Grils3fvCCas8iM?=
 =?us-ascii?Q?lV6xgfgyf261+sKmZIqQ2BnNZ7eOqMVq8QiWGNtN63tuFBwiZtJC3XMN759p?=
 =?us-ascii?Q?DUisg0QBRCG2esFnUtboyDkXBydS1mzk3Ryp9o35ym1c6W5dGxlIUOhg5S5q?=
 =?us-ascii?Q?2BROOMuVPgANBjcEL/znVTKc/a6rZ2QeQIZ0tmYuiSQ5VmKQrr5HwK0q5Zjn?=
 =?us-ascii?Q?oevL+eeOCC/6+GlItpSbCbIqfY37oResJZsern8MzYhXDZsQC+eLTSXXSrwj?=
 =?us-ascii?Q?ZmcgkKVRVZkMeZMwBQVI9HUr1TCe6Fp7HbIN7+1NpxGHAh7WafaOjorQiHID?=
 =?us-ascii?Q?8GXAMfvbZvaxE/BWfLj7TM/IHVz4iJ/+xtzBNbCcsuO00K5rZWS4LYXorX4m?=
 =?us-ascii?Q?yUxvdIR7UZvT9iUpgFJkCoWOODMlPQyfby3a0ceuoq11+7vsgJ0X5pBeE29u?=
 =?us-ascii?Q?kYD+Hs9wLs0Bfr8qOyI1BFVFi5t57ZRd2w4qC0RrlK06DaQ/Z4hpUQG0R9Xk?=
 =?us-ascii?Q?LYJz2/GGvjA2dpjnecO4dVY2VgaSHqd0djsPc3bynmkT4IpaPPw8fEub7koA?=
 =?us-ascii?Q?L/MlLuxlK5EdUF2TaK1r1Qr+KrN8YdZ9qhqj1suXLm/akCgXnpRN5gW5E704?=
 =?us-ascii?Q?wZ9QbMKDGgrfUM2hJRetTxzz9iXdkEnMbp6/vnw/ALoERoVuMW4Sa7iTojjY?=
 =?us-ascii?Q?yOO+urxRPG+k5oNX/p0Ro41EXqY4O1whfmpiC8gRz/CNtT76gXgYE9+NqOlj?=
 =?us-ascii?Q?gJw8QefB2IDbL1iedXFgDgOHLtZ0kidhXbXzMncefSZHVnvvIVlZF87Qpgmj?=
 =?us-ascii?Q?RuVlncCFs8kw+8Sq56wW+fvby0DT7336rov37b6fysGxBySFivYqhcexFIcL?=
 =?us-ascii?Q?3Uq6wbcRUFAQZ6GWFJEHIIvnMNmXSht2RvK3LZnfsJxaVeAF5eAodzQGEAEO?=
 =?us-ascii?Q?DO+cOE+8Vv3daTFPnN4TXUKiDJvfP5YLTAuq1Za62Xo5z1enQ1+Au087wxtq?=
 =?us-ascii?Q?yc/el7foPuahaap+0/CjUF0jLiEmcyzhcXi/kXimqaxh4aUoMpAJ+1gYJHr0?=
 =?us-ascii?Q?7MOMgiKmerRcus/p37d/VylqC5CGGynhTW0IokjMh7gYJxbpTa53jXSkV6MJ?=
 =?us-ascii?Q?dBXGUmTBzojgRc6nWwuQZsCZ7V5O+fuixeRxJNrQqDnf+Be/t+hGYPSkTVZH?=
 =?us-ascii?Q?QcyhbI5UZf6tQLWrDgAk/cWCjRp8Jvr6fiCMf3ZxUaZP4flkQrUlEtgSn30+?=
 =?us-ascii?Q?tT/rhd/mIcTrV0F1UsfKDHtSdF85i6YMEoa2ztuu/v1Ba1Ktg5fkPr+u4W8M?=
 =?us-ascii?Q?4O06ylF0ci+IVoivWff+L0hYHrtitKb71grrYczk8IZSDO1U?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 20205c2d-5dc9-4125-cdf0-08df5475451f
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 15:17:55.9023
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xb7ERjdNC8GvtN8EH5STs6s6eQRBjRkNFXED+hEGllMzSVLGF0/b2RT/5tvkgdLQ
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7434

On Thu, Dec 03, 2026 at 05:38:55PM -0800, Nicolin Chen wrote:
> > +static inline bool armv8pt_check_is_dirty_s1(u64 *tablep, u64 entry)
> > +{
> > +	return (entry & (ARMV8PT_FMT_DBM |
> > +			 FIELD_PREP(ARMV8PT_FMT_AP, ARMV8PT_AP_RDONLY))) ==
> > +	       ARMV8PT_FMT_DBM;
> > +}
> > +
> > +static bool armv8pt_clear_dirty_s1(u64 *tablep, u64 entry)
> > +{
> > +	WRITE_ONCE(*tablep,
> > +		   entry | FIELD_PREP(ARMV8PT_FMT_AP, ARMV8PT_AP_RDONLY));
> > +	return false;
> > +}
> 
> Could this be "inline", matching with armv8pt_check_is_dirty_s1?

Yeah, every function in this .h should be inline

Thanks,
Jason
