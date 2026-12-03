Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.193.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796305545;
	b=PQMPbFJJWdF5putNLxsjvX0Wm47EnbAAkJf+KHx+UjxPKqprAiyJoE++iCDcJmAA5BNj
	 3QjfgfzWN6rtbqJ3xsg2gov2gTEjEMKE9Se9gbxQqVyQg6fBbSNQSr+DQ7eR7beSlXW4+
	 gAsufTelUbDdTHwX3bot38k/M9KMX3o/2Rq/ZxPoDOJKlbB/Gy8AYLyhys5DWTx6rRLJG
	 xyGRrwA4AhiHncjKCQtMzDb+u9rI4hTGhhB8p6yftCRdloSKeH8ho1BxhPBJidTvDJ1jy
	 9O4qaKeL3WkgNkczAv6tCcICakyO20V8QV3QmkfXSDJ38c1zrBPYWFCchbTmnPxUYFA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305545;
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
	bh=f7kvnGHwyuhpKi574dn3GKgcYH8naizkLpewZdsTV54=;
	b=zZbcfYCLu+2r+mU1aI4lWE74obGZGRrHk1sBpQnjg9lXfTd1DNOULI9fhaLf7UhST5Qm
	 DAGeP0bhhBXuvUCvTQUYAfp5/W4GCd+1po/MOXD/iuYBJGJM9+0B/P+zUUMO4DFKnZQN3
	 RvbF+LSCJ8n+7VSGqO9iqLqTnzALTpWuFwMM0gV8rs1R8VTJYok5TrBYmaS3RCzIyv3hd
	 at4+npBTV9DOdM/kCFEDFx3rvOjvuvHPxjm0PExTjrGTrQUIrxcuycwSOa18JfyIf6aKh
	 Zx/3Tabk0nkZqbXVCYu+VXLHXgw8mqBSBZkSE9qKguIDQXBZCHr6pjnrQcTJ9yn/fZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=GHipyvW6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.193.17
Received: from CH1PR05CU001.outbound.protection.outlook.com (mail-northcentralusazon11010017.outbound.protection.outlook.com [52.101.193.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3837606A32C;
	Thu,  3 Dec 2026 13:45:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3837606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=GHipyvW6
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ubikAT4v8CHSAEXBpqAzydFxKfSNADHDT0/AI4XUCTKSCKoNI/EIpQhyijDPc5Js6iPh/Or6f1NUxlUUw8nmBPcDrUg/Q/QZKNKHdWPE0ewIhhH71fZ/V/c8QFxiQHpFLxVDCTLZt78j051b3Yyavq6HcQvxvWkS9ptjsmcLWSkEvqgo1PGvScmMEAbqWjujj0uXajD6CZc+gh6L2CZ02d9c0770WGJMDDu1jENJtZ1UM30HkXzhSXB1wpzsBBfqEYW/LAj4NeI4jOGO1ufbMwFBDGipsHLrhcBGs1oQ7gWsNwIKyoF+Y6pmsSTmkmGJ+DdPVxzMG7z02OgaERqjnA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=f7kvnGHwyuhpKi574dn3GKgcYH8naizkLpewZdsTV54=;
 b=SpvpW7NMMUGy/+ILhHvOZKNGt86lVIh0w4Tz2ZvgtMkxbqKbxiUYoDKXmffrvhoEbUeNIOiLUq04rwzcOdgKG/R/iXxEwN3IH5yZlvT2IGmIuf9265e4tQxSEBae+soT08OSOC9hKUVZPf2gu0Y33RoyG6bkjjuiSb4z99P3nw26NSh8Sqx/DNp5MwMBEZOuPPonYM/tzIkGdI/JDX8ba21LfT0VqpkbDxXgOMYMi8sQYB5CLyPn2rWxrBd0mppj5HcMFqQWd4CSz6Xm9Lujs4VUylkFiS0V7u7l2VHSJKj8hZf9WMUI5jJeLsJufzN0gjaoZkqqUF+9Ak5qPSx4/w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=f7kvnGHwyuhpKi574dn3GKgcYH8naizkLpewZdsTV54=;
 b=GHipyvW6i+Rnee4/M30TV740Hx81JiaIVWktZYnEhVYdltZ3BeItrHsrW5cbUjbl42NlNPSDfbAPyLpHHZbonYmbCCCLa1zzzk8+UkLzLgsWzrBBIXaO88WbAOo1E5DKzIZLEKbGzxamDjOoSSxOaEPiZ+rziFI0+uV1SiR1mFkc9UUeQmG3ZUkGx1M8/XD9u2SJmcTJI4kiIO0n/VQBhnCQDuuReqRs1Yg2KlVGjOcGQLuMSWFc0VavIGjsx9jZCgSonl/C1iG3gHArYXdZMPuuwd8sC76076dj8MA7DIpLkBtpAzgon1y9wl77OvPrm6Q5KQFLjD96ldThwQ60aw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by DS4PR12MB9817.namprd12.prod.outlook.com
 (2603:10b6:8:2ab::22) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 13:45:38 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 13:45:38 +0000
Date: Thu, 3 Dec 2026 09:45:36 -0400
From: Jason Gunthorpe <jgg@nvidia.com>
To: "Tian, Kevin" <kevin.tian@intel.com>
Cc: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>,
	"linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>,
	Alex Williamson <alex@shazbot.org>,
	Alexey Kardashevskiy <aik@amd.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Jacob Pan <jacob.pan@linux.microsoft.com>,
	Joerg Roedel <joro@8bytes.org>, Jonathan Cameron <jic23@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Krishna Reddy <vdumpa@nvidia.com>, Lukas Wunner <lukas@wunner.de>,
	Nicolin Chen <nicolinc@nvidia.com>,
	Robin Murphy <robin.murphy@arm.com>,
	Samuel Ortiz <sameo@rivosinc.com>,
	Shameer Kolothum <shameerali.kolothum.thodi@huawei.com>,
	Steven Price <steven.price@arm.com>,
	Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Thierry Reding <thierry.reding@kernel.org>,
	Vasant Hegde <vasant.hegde@amd.com>, Will Deacon <will@kernel.org>,
	Xu Yilun <yilun.xu@linux.intel.com>,
	Ashish Kalra <ashish.kalra@amd.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Jonathan Cameron <jonathan.cameron@huawei.com>,
	Tom Lendacky <thomas.lendacky@amd.com>,
	"kvm@vger.kernel.org" <kvm@vger.kernel.org>,
	"iommu@lists.linux.dev" <iommu@lists.linux.dev>,
	"linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>,
	"linux-pci@vger.kernel.org" <linux-pci@vger.kernel.org>,
	"linux-tegra@vger.kernel.org" <linux-tegra@vger.kernel.org>,
	"patches@lists.linux.dev" <patches@lists.linux.dev>,
	Lu Baolu <baolu.lu@linux.intel.com>
Subject: Re: [PATCH v10 09/18] PCI/TSM: Remove the legacy guest request
 interface
Message-ID: <20261203134536.GK868208@nvidia.com>
References: <20261125081121.379481-1-aneesh.kumar@kernel.org>
 <20261125081121.379481-10-aneesh.kumar@kernel.org>
 <SA2PR11MB4844593AA0FBB3F61577767F8C4B2@SA2PR11MB4844.namprd11.prod.outlook.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <SA2PR11MB4844593AA0FBB3F61577767F8C4B2@SA2PR11MB4844.namprd11.prod.outlook.com>
X-ClientProxiedBy: SJ0PR05CA0022.namprd05.prod.outlook.com
 (2603:10b6:a03:33b::27) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|DS4PR12MB9817:EE_
X-MS-Office365-Filtering-Correlation-Id: 4d0422c6-eaff-4085-5474-08df5143b6e0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|1800799024|366016|23010399003|4143699003|11063799006|6133799003|261102123227099003|10067099003|56012099006|261021130227099003|261026140227099003|261021121427099003|261026130827099003|261021135927099003|261022113327099003|261021123027099003|261026121527099003|261022105027099003|261022115727099003|261022075727099003|261028144727099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	yn0BkuPlrSajEzLCUD+x3Phj8R8l4PXEOl5bHb5k4fHO4fPlhnqMzCpTzWvlKQpxi2/etKP7Dm2aJo1GLPwnm+OHn1Rs+6UdE6s2LJtZRs43t3VCrHXi/oT8OX9Mib/SEdnV79CYwOhqamqtU8TLjCfdb3rVGF1vyIPRKSvHMV4e5rVue3614qYCDY3jGmViDbdRgOCd7CRgpGe21/rxpwZsOVNLxRRHgUhrtvJ47T8SdTJQHpqhxjS5nbN6ogrSn6UNTz4YxmgcueQ5aQwGJRwT9akBaF91j7I9XIZCxe3GyylFcnagS0yNwtqlIiytZMfXRl+Ms2+msKyRaI2Y8wT9kraehutdIYuTtG6mSOgsukYreTuXVc2IV7wPHDmkTkDmCFA5nBM4O4lElHODQCURSvIVVbAirPbnyJkaApA5RmKcVjMM7nK2u9minaeK9iy0xk84vDOSe8CAFv4tUZu7BXezMqKKBt240Fo1dxlgle8swwCXCvR+PW4e31e/xYTCF7wqmOolG55wO8IefQB1skh+vZ5LCQMsFh3Zo6hUG5ALQhUAd+TKUNK/lDppl9pj0U9+hTxgZv/rDzJcF2L6LF7QFn5Aa04T3s9Pg6iKRDnwq1vlkGiAe+eMiczitbRJoy88soxYXJE6IMCCG/sq913wQya2olhHqAurAc4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(366016)(23010399003)(4143699003)(11063799006)(6133799003)(261102123227099003)(10067099003)(56012099006)(261021130227099003)(261026140227099003)(261021121427099003)(261026130827099003)(261021135927099003)(261022113327099003)(261021123027099003)(261026121527099003)(261022105027099003)(261022115727099003)(261022075727099003)(261028144727099003)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?7j4XLMhqBTs/3l3uCWvFAeTU4UDC73BTWDdgOmsDtDn/osk9f9WgYASb0BuA?=
 =?us-ascii?Q?lqmtpSIaLFEVs32IWzBYL+Oe8+2GeR4MKtjPGsq2U9ZSV0yo/nTaQRNADw8i?=
 =?us-ascii?Q?Fx5FFo+2s37UE7qPsB0aNbp2rsz17NtBv4r4bt6UC7BGAvbczOSezZMir1yj?=
 =?us-ascii?Q?YGCoDHvwIyZMpvHzgZRuhouAvo392PCFYTdLHf67p60tIF0ChPOelrbbADHQ?=
 =?us-ascii?Q?wGpi8SRCqDM75+W6/TOmvJSWktccDvtbhGyWfSny9bSF5999FOD7vp/q/1MD?=
 =?us-ascii?Q?7kJseJD2udh8R1yJhi6wDuyn347R0StdROBGYQovvY9ntW4BiVybSU4SzAK1?=
 =?us-ascii?Q?4ZPjH9OONzRmsQ6TLMhRGmoFFslp1bm6F2r9Cax2hN5p6qf20526MfekfkVF?=
 =?us-ascii?Q?+iLeQ1IswLKwi1uEibXTeOrjlHD/U2SxqNswS50ZU9vbplCOXnattGveWX+5?=
 =?us-ascii?Q?dUDHvSbx9sxE3JS7/+ka5VhPU69ds+ol+vqB/DSSE8ANsTrkoGkPSCHFs7zP?=
 =?us-ascii?Q?DOsWXxKQpKrt0fcxj+0v8WT3l6EZpGxon8o5EWU6Uy+8kCsUhE1yB0XYvkXa?=
 =?us-ascii?Q?T/JiXWkWN7VIo619z4hOGJCpnK8brKHJExCzn2jrsoihrDNW5EmIBqbYXYc8?=
 =?us-ascii?Q?49BZAZCt4gOiICdSR6PZsl20BbcAri1m1vr7b1Cynlep1ivQHhWJQpa4xi9p?=
 =?us-ascii?Q?vEDMz3QDYIqY4d5QFv9F5dN1vQCZyOTiYHvuWt6B8idShkOffqFN5TEhPdEX?=
 =?us-ascii?Q?yNdo/gdjGyLMSIgZ22KMkURKK1aWgUYubbMMHv0zPpNcF+VLjJ9t0HKFYK1k?=
 =?us-ascii?Q?Ziz/UD/aWyzsDEDplk4bvz6A6Ej3WEOBOTX0sSVSy9hNzIQCjltS03K20GiO?=
 =?us-ascii?Q?CkkGqe2QdJ+NVpoF3QrpDlhZ260Q97FVodR7u3YayOzEq83X96XzklNp6/YD?=
 =?us-ascii?Q?mvryk4C1x4OYpNxCcL+aeF9HPM02F7epBqrIDpvkMAS8yChkLkFIsnvGsFgT?=
 =?us-ascii?Q?guhqANlCTBlyC2qOZXsbxX+nssHfevCm1yq7PZ8wUitZeQ5tDv8v3ti3JbTd?=
 =?us-ascii?Q?3XrBvrYgRv5pB/taP7rsKAfWeXVfl0J/ayCLmiHcOIoeD8OFSCvaH16JaAZ+?=
 =?us-ascii?Q?sqXlhECdjDrfJyDkoiBFXked+X1NrsxYGQSsJHed8v8G5Z7Zq97OhkX3xfKP?=
 =?us-ascii?Q?xMu+wpmG/vU4VY5uUg2B10ISwxVyq0jQTeB4MwzExUqT61FSeBzoScO2j1uG?=
 =?us-ascii?Q?7V+efTfs1p6nZkGyBemXratoXIIh/bggCsHwOJuDc3CUQWQMPugY1dA/6eBQ?=
 =?us-ascii?Q?emibHfPAZdWFec+0Or86WFDGtdGpbJ5f5JOqSHvOiNO1kzF7SwcnY9Ofc6ZW?=
 =?us-ascii?Q?TXIpsfOO3pnKQjMmcOF8gMnQjH5sEJtnq313gm9El31y1zns0U/EQJ4oTSg3?=
 =?us-ascii?Q?lnV685Ac3xOtMkm+0fXLHaY9m97KoTuzHjzMODT6YQpxnkKbYTDX+VsigwUR?=
 =?us-ascii?Q?PFz0B2tXWMZ45Op5hq4OoNL+JoY+klP/dCfhleM5n3QiVPpHA2Wid3dpLXkp?=
 =?us-ascii?Q?XGEqC7gvzwZzXnu6b52Vyitkxtcoy6+W08V6wzJ1tWyXXzTWb/XvnP5h5HY6?=
 =?us-ascii?Q?nIwPU5rGb3MSCO9pwxSzsIgPH78TKwyekA+LSzJl9jy//e9Z85HpBRv9x89U?=
 =?us-ascii?Q?53zaTIHcxPk3T0KxpchSdc8SWP+1QctWPwkal50QEsBzeDmj?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4d0422c6-eaff-4085-5474-08df5143b6e0
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 13:45:38.3644
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: OVYPzaEJQcfvaMQlahHUwvB0w47e0cHBmP5t9Lzhcyxw4EfSLCKzVqxdsXs2hWRL
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR12MB9817

On Thu, Dec 03, 2026 at 06:04:27AM +0000, Tian, Kevin wrote:
> > From: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
> > Sent: Wednesday, November 25, 2026 4:11 PM
> > 
> > Guest TSM requests can now be dispatched through the IOMMUFD
> > IOMMU_VDEVICE_OP ioctl. Remove the PCI-device-based guest request entry
> > point, its scope enum and the corresponding PCI/TSM driver callback.
> 
> IMHO since the legacy interfaces (this and bind/unbind) has no user we should
> simply remove them immediately from upstream kernel.

Yeah, after we sort out the drivers/attestation a bit more I want to
take the same review of tsm.

I am kind of feeling none of the sysfs will survive.

A problem is we have a mostly unusable AMD driver sitting on some of
the APIs so it is a bit of a trouble :|

Jason
