Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829899;
	b=xyBlVuzneYS3RUlASAiT4Im4Kyga2bcJA1wvx7DnMcNfJUP6k7m7q2LGnis5rXRmKvyg
	 3DqCcz/WW2qCSELTw1nuQ/AzqZVQrGIorAmck/XmRMbhTu8C2DoBb7R84zgM0JIOGkC7Q
	 sbL5QMsRBoaoniHaylAC3DAMKYNUzsMDdwcyhlo4Pck3Hrvp5Tb1F2qYi3Bt/xbqqHWhN
	 t7G012tL6/114EdyVA1OHqsJG2SZx5803VZrM4PSbe/wankAtN1yJYsTFnIw1Rv4mAjbN
	 b3ecwVK72504UqrnhphomVXZESgXUjJpdA30beTlWv3WzDC5n+7J9PjG0R+NxkYdyNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829899;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=yAF/7HfoK3FRIdQro44RFk6Kt52szgU5hmXkHazntXA=;
	b=Y7A403F/Axc74zfjgi4K/X9+X8awEHefiKxyEwxB5pXfXCqw0xb6psa1l/FKEOQFSxLy
	 tO/uh2sB0em25TtmZidjTfXWTYZtMbJsjo32tByVSRK0DTcMR416eu/u9xbS+iiPCyZVc
	 CaTY+NOpEHUyz6Lh4sknEayYu2nD9bu3YqefdjCT3ZJXEyK0xE34gcA87BBwgXiUHqUjN
	 eJVwcpd588Q/CgvrEXFdhE+8aozju90caypOj7+yDM3haRd7u7A2t3qLp/T7mcbORZCwX
	 0LRp1Kqq01j1hOeQecsH/mZ4RW2883wQE9V6T2TzbjJLoBSHfvuiayTJnMmd+W9HF5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=pLkBSuBL;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20654606A6B9
	for <patches@lists.linux.dev>; Wed,  9 Dec 2026 15:24:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20654606A6B9
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=pLkBSuBL
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-949664ee41cso132529285a.3
        for <patches@lists.linux.dev>; Wed, 09 Dec 2026 07:24:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796829898; x=1797434698; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yAF/7HfoK3FRIdQro44RFk6Kt52szgU5hmXkHazntXA=;
        b=pLkBSuBLyNclzeyhQ37ydUn4UR0rPYuVsxr3ejSSilhA8NEMlwbRUZmelEMeHiNaFQ
         hrINd5iPbVQXsplvuIcQxCoLg/EFF0hDttc+v6xyzj6vPVv9c27DSsZDXGryT3RlxVkD
         zBWx00pgMMeq7zReeF9Ak4n4iZDkj9QiYuP7i76vCK8N2K5l+S62Oekzx9qe+hK0PMHJ
         tZTI/PWmtJ04zrRfg47yLKMDprNn2jVATCr7pzLzibA9Dlol7mbSMaTuXwWCvHEqEYqv
         v8eLOMTahtNHkdmaXKOcgETVVIZJBTFZj1exysUPjDdJqkhrQwJGmsZlR41HIar9P6zL
         3nFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796829898; x=1797434698;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yAF/7HfoK3FRIdQro44RFk6Kt52szgU5hmXkHazntXA=;
        b=u3ZM7M5QfyK7/RZ5OLPfY0mKGYcjwxw9ZFmT2F0YXD2W4VFkp4pyVqxo8xZT+HGhX2
         5wr3Z7r3PoHzDMIBERda0c5qeFKSw9rsoFc2og11ln6AZ6QiXHE6bba58X+QuZX+YTit
         5oD1KuZiUv9FaFG0Y3VFMzPcpV6Li1aE+YpmTGdY9pg7com6NICP+Ts7ed97aflPCmwX
         ff1FBSsCj20DxMvHs2X6NzR1NlXKhFLDieH1BHyvgOvDfguh5yvDFQcRw3P0/Dx0VcAh
         80g+v0+wj+fsbeIWtDM34YocIhqqa3IBZvrsX/n4cw7islLZLL65ZRh3F/vxccAkWQ6b
         EQXg==
X-Forwarded-Encrypted: i=1; AL+hErHUjB1VslheXFO7vgXTQed8bbBtN4Q138Da4kAN3NA5J5rU8nvu5w+5vhh/lYPx3IoC7lBhEslt@lists.linux.dev
X-Gm-Message-State: APuU4Z8LmrcRXA3OT6BmaY5/+MSVps0OGvxtVw1f28TJWAeLIcP4r1vg
	ESwfCcXyDoDeUJ8bQ608vBA9iWnRwkeJrEJ7GV1oPE1E92eNrJi77o3SxENARwaE4RE=
X-Gm-Gg: AZFdTZfcxAENkloVf/t2g9H+NgZys6A5uj4HxRef5zEOdv31ENIcz3gd0Dqb4oijkZ3
	Mj/+p1e7MmICE8zPGBrhqcfyAz3DR/2pBKggIT2tNK5D5s/WAbQLwFSjJQxO08vZG1WL7VWPXaY
	wYQD8RGk75qBN26G/DOrAJdQqyMOigePaNh45InO32nAi1/N+BBl993e3PAL7l6Byo7muFYqHyN
	BBkjfp9VI6aUX7gllXkChbwc50vQtrx/Bvk5h2ptOj/SZQyuVnHy9jx1c57bJWU2WZe1zJ3IXry
	fkdu1Jc1u4ZlJZm6SMWe60b88BSq6lYDguSXPYagLxFtDeBghEpCwfwy9Qf+koZzQxWobgfR7+f
	CJk/rOG6xCSQ635zMm6ZKjyTP+k7aWarrB3+Fq5Op0L09LMDm9hzbKzXFdkaEIa3ueS8NSxwML+
	i0LR1iYEZNmP0/Wl1yg2Ce/XfUpyNJVg58E9GrEG5RhYJ5J+UMC93mBuXelLniAJQuc5fGdQx5p
	7CEQsyPrWi4GaakqGWXCuwrQvfjbwVuClfrbV1sy6L0vG2qC3F5aVjPZttapL+5+LFxqKfX8cgA
	oSz3mo1s0DoigcmjkZ2fexvffRRK7TLywOLpFMRGRomc6/fno9uWYvj7Gf3IRfvZfAkgO5TNIym
	HfdxMZV0e
X-Received: by 2002:a05:620a:29cf:b0:94a:889:5a33 with SMTP id af79cd13be357-94ac2d3e5a0mr563016385a.30.1796829898111;
        Wed, 09 Dec 2026 07:24:58 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac44773a5sm200873285a.40.2026.12.09.07.24.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:24:57 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xbJXN-00000007B3C-02dA;
	Wed, 09 Dec 2026 11:24:57 -0400
Date: Wed, 9 Dec 2026 11:24:56 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: "Tian, Kevin" <kevin.tian@intel.com>
Cc: Jacob Pan <jacob.pan@linux.microsoft.com>,
	"Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>,
	"linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>,
	Alex Williamson <alex@shazbot.org>,
	Alexey Kardashevskiy <aik@amd.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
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
	"patches@lists.linux.dev" <patches@lists.linux.dev>
Subject: Re: [PATCH v10 14/18] iommufd/viommu: Identify physical IOMMU
 backing with a tag
Message-ID: <20261209152456.GF1074888@ziepe.ca>
References: <20261125081121.379481-1-aneesh.kumar@kernel.org>
 <20261125081121.379481-15-aneesh.kumar@kernel.org>
 <CO1PR11MB4835458425AAF082CFFBAFF68C4B2@CO1PR11MB4835.namprd11.prod.outlook.com>
 <20261203155422.GE1074888@ziepe.ca>
 <CO1PR11MB4835B828576D75D3BB1E62CA8C4A2@CO1PR11MB4835.namprd11.prod.outlook.com>
 <20261204162855.00002cfc@linux.microsoft.com>
 <CO1PR11MB4835C3DEAC79712FD58A09958C572@CO1PR11MB4835.namprd11.prod.outlook.com>
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CO1PR11MB4835C3DEAC79712FD58A09958C572@CO1PR11MB4835.namprd11.prod.outlook.com>

On Mon, Dec 07, 2026 at 05:49:14AM +0000, Tian, Kevin wrote:
> > I think mshv/pkvm use case of viommu may present a subtle exception
> > here.
> > 
> > In case of attaching device to a VM with hypervisor owned S2, it is mshv
> > or pkvm that owns the pIOMMU, so host IOMMUFD has no visibility into the
> > mapping of 1:1 mapping. As we discussed earlier [1], we could fish the
> > viommu ops from partition vm file. viommu is per VM[2]. So in this case,
> > the iommu_dev is synthetic, does not represent a physical slice of the
> > hw iommu.
> > 
> > I think this restriction "device->iommu_dev == viommu->iommu_dev" still
> > works for mshv but just wanted to see if there are things I missed.
> 
> yeah mshv could still fake a per-vm iommu_dev to ease it. I guess having
> a valid iommu_dev pointer may be helpful in other cases, but no concrete
> example now...

There is HW where mshv cannot hide the per-iommu differences. Unless
you fully give up on guest command queue.

So you need *some* way to create viommu objects linked to specific HW
resources that encompass specific sets of struct devices.

And userspace has to discover this so it can create the right
groupings.

You are probably right that a fake iommu driver per grouping is the
right way forward for a future mshv.

TSM has the same general issue, but it should be able to use the
physical iommu as guidance for the grouping, and userspace already has
visibility into this.

Jason
