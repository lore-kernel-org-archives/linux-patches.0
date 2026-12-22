Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=139.138.36.223
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797900221;
	b=Gfma7L8dOB0N8Ox7CBFv0hD2o0PKzBNJqcDPjWDuNA7hFV9N2boaxitFJ46+WsLIQFr4
	 LYxfEQpCQhtguHdQk6eM4LdtViycZs0ltKL/akPQFgInteD1HIaWB1jz4krdTau9mAFrs
	 6X2Lon6AhF+UKFXibXlVwModPhvnD8MCnTlk1pDzrCCiqmQUkwwe5VDHAyJd5cjLjScGR
	 1j0wUqIsh3EuCM66OgEAL3VFe+3/UVzbaJhWHCGgeUHs2mHpSdyz+cHpNCP3DN+MlYQo2
	 x9L8pcfdOod5vuiHZ6GAniPbKB0cXN+R+3XDclBM3pqci4r6o0T7iLmoL2Qcr/URMlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797900221;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:Received:Received:Received:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=n20RFxpbYpWciDCkYdcNjan9sTxmPFbY5KIhstjP4uA=;
	b=fYJ7nb/VthmgxTtgnK3C4tMNKcruJXrxJC7A0LbKGOzwj/pWzdQel087A2gz7IQONEH7
	 XfInbYR4GZp36l4HJCys8t8/JsKneB37/DZeHKlRNF+k3DyHyvle3U5oyQRrPyYZYICoD
	 m1qJGPSW+jbMvAhfJG//DDMXppeePHaVvVi912elR37qFyMUbH32CGYeurkmW3b4JjFME
	 f0hKgB4HWqeER3X0Bpl+sNYhEPv+6IjfwKqaDcTqtDsHhKWB6H8F2aDO1eHXk0TtlFrUE
	 sxYPTX9AeYZ4PWAIYMNKcqq9kmlLcnjGX7Zmp4bl3qctuPgC5r8tQTXK1y5LUzJ2rcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fujitsu.com;
	spf=pass smtp.mailfrom=fujitsu.com;
	dkim=pass header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=QR0hKHWJ;
	arc=none smtp.remote-ip=139.138.36.223
Received: from esa9.hc1455-7.c3s2.iphmx.com (esa9.hc1455-7.c3s2.iphmx.com [139.138.36.223])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2302F606A31A;
	Tue, 22 Dec 2026 00:43:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2302F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=fujitsu.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fujitsu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=QR0hKHWJ
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=fujitsu.com; i=@fujitsu.com; q=dns/txt; s=fj2;
  t=1797900220; x=1829436220;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=lZZKsP3bW2/jCz5eHhoA67T29el0+AvO1YxBsWdJFXA=;
  b=QR0hKHWJpcvh+7eCOsiSkX/z913JKOz315AVbnJ/01v901UctQOr2ID6
   yXVhwpdwwz4J4Ty8/BrXDgA+a81mZulbHMCZXV7XPD8Tdpsxcc6TT0af1
   dSwsfDSPNb5dh6C0G4gkFofvS7HwtWMBCEojQwr/fJ3iAFXftnIMJTSrj
   r3+wnrHBDLC2dEHVM1Y1vIkdKlERsxlnnyjv3ITAjBYVyWPSqNUQrchav
   3PRf8+KIQa7yWFMN+rKo1J4ff7QVr9RJTDypbp+juGUEmIZw19ZYv2IHE
   CBWSsSxANusn+qA0ceOCkWxG6RRpOpAkXW661pY12C8hmF+w/DEozg0SA
   A==;
X-CSE-ConnectionGUID: /i4pn4BlSsipUtq8tw7vjQ==
X-CSE-MsgGUID: 9UiZn+EsRQm8WS0QVkPMng==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="253775644"
X-IronPort-AV: E=Sophos;i="6.29,118,1794841200"; 
   d="scan'208";a="253775644"
Received: from gmgwuk01.global.fujitsu.com ([172.187.114.235])
  by esa9.hc1455-7.c3s2.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 09:43:33 +0900
Received: from az2uksmgm3.o.css.fujitsu.com (unknown [10.151.22.200])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by gmgwuk01.global.fujitsu.com (Postfix) with ESMTPS id 382AF8204D0;
	Tue, 22 Dec 2026 00:43:33 +0000 (UTC)
Received: from az2uksmom4.o.css.fujitsu.com (unknown [10.151.22.204])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by az2uksmgm3.o.css.fujitsu.com (Postfix) with ESMTPS id E987DC00312;
	Tue, 22 Dec 2026 00:43:32 +0000 (UTC)
Received: from FCCLS0092175.localdomain (unknown [10.8.124.162])
	by az2uksmom4.o.css.fujitsu.com (Postfix) with SMTP id 9580F4024A6;
	Tue, 22 Dec 2026 00:43:28 +0000 (UTC)
Date: Tue, 22 Dec 2026 09:43:25 +0900
From: Kohei Enju <enju.kohei@fujitsu.com>
To: Jason Gunthorpe <jgg@nvidia.com>
Cc: Alexey Kardashevskiy <aik@amd.com>, catalin.marinas@arm.com, 
	will@kernel.org, "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, 
	Kiryl Shutsemau <kas@kernel.org>, linux-coco@lists.linux.dev, Jiri Pirko <jiri@nvidia.com>, 
	patches@lists.linux.dev, Yeoreum Yun <yeoreum.yun@arm.com>
Subject: Re: [PATCH tsm v2 0/4] Start building drivers/attestation
Message-ID: <aynHZs3rC6tjhz1P@FCCLS0092175.localdomain>
References: <2-v2-f24a29e72636+3bb3-att_start_jgg@nvidia.com>
 <ayh5eXr_4xWPBQxc@FCCLS0092175.localdomain>
 <20261221170522.GF130723@nvidia.com>
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261221170522.GF130723@nvidia.com>

On 12/21 13:05, Jason Gunthorpe wrote:
> On Mon, Dec 21, 2026 at 10:03:02AM +0900, Kohei Enju wrote:
> > > index 841e21afde3d82..e1bffcecea65cd 100644
> > > --- a/MAINTAINERS
> > > +++ b/MAINTAINERS
> > > @@ -4041,7 +4041,6 @@ F:	Documentation/ABI/testing/sysfs-firmware-cca
> > >  F:	Documentation/arch/arm64/
> > >  F:	arch/arm64/
> > >  F:	drivers/firmware/arm_rmm/
> > > -F:	drivers/virt/coco/arm-cca-guest/
> > 
> > Is it intentional not to add the following entry?
> > F:      drivers/attestation/arm/
> 
> Yes, it is not great practice for the arch entry to refer to
> drivers. Drivers should have their own entries and they can include
> the proper people, including the arch lists if that is what folks
> want.
> 
> I encourage people to come with the entries they want for the various
> drivers..

I see. Thanks for the explanation.

Thanks,
Kohei
