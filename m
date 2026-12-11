Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796955721;
	b=JFi17ktRw2Jgla1TxgEOhGgBo9W8wQW1NL2nz0ufTVolGSzB6pJ16MNZQBkpYhKaUyZK
	 +MMCnDOXtqj68MCGmOT4vT4iXK78x3ESkyOCuy0RjIQkdFz0GU1VNs6D5c6ZWXBjlQaX3
	 jn9zqEqWRXDgF1Pzcq4WdfX8WsPpbDJlvXkRp8h3EbtIi2J34Zl5cg3D63sHCaA6/L0JD
	 7skzn7hzewMZHEo1D1xAhDu+094ULWolAo/8/E2j50OZeB0Y8N/RXA1Dz1aRccayl5bx5
	 dTIf7VQxbzDpRn/R7DfubAJ7DdgKnnOtO9xt9m+IKdxNIKHm8KG1ut7JEoWbWe8EgBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796955721;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=LvrS8ukPYKpHNX6MlNbNK+v8DaCjiZ9swpyb9JOfQ8Y=;
	b=UbP6gXEFf+v8ibAfK63jVVV7ZKxBp3oWrbDYOGBrg8eKWdduyzlZTuWpDoeAXu4gVRCV
	 xABLGwbazYj09xbgEs/I9vLxXtNCaa8PPTVnaORxMlhRWYKVhuRqwrJK3Iao0qFptsYmu
	 KjB3xtzvKJUMxXuchZR2vZvXG6MP99xahoyEVHJfGUzKZQbvJ8oxoNISTSN+eDVrYDBgx
	 BlMm1CcbXiFnMwYEQD/5ZPeXaq/dlk+C0UfW2dLjQ61qGFvZr/NDJ7p6mQUthXEZ/X9jC
	 kWzKabgLIN1X5iz9prQC5p62SEkjzPXDhYU3qWmPJB1xMdMfIMdvTU6pXsCPVO0KTMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=UsuSwo8J;
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC7C5606A31D
	for <patches@lists.linux.dev>; Fri, 11 Dec 2026 02:22:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC7C5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=UsuSwo8J
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id A159140E00B8;
	Fri, 11 Dec 2026 02:21:52 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id qdHhvqsW2FY3; Fri, 11 Dec 2026 02:21:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1796955706; bh=LvrS8ukPYKpHNX6MlNbNK+v8DaCjiZ9swpyb9JOfQ8Y=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=UsuSwo8JcMtsVAyieCJDEhfUB0yzfgtBIDWei+RVqoGAPvL0eygUTfaAbDyvOs8yT
	 o+J9/ULnOSZmVPEyQiGbsKvWTdjkcSRa9eZWp5tAk+MSSXrubxG5bhW3AYuMX1IVV+
	 PeRCXfMLX/vu4y7b4B8uTsCbpcWopZ1SPSVfxGRl5WkJsbrL44vQ7SWh/08KNUcq0x
	 v+6AILjz47J7hr28l0i8/pPHCi652lWvATWXFA1a97UkFgP4TBWPiPX570WUWJZ9lo
	 uHukKYlxk15dZ259eaQBd1w+Nw/PhDmNngxzbKWdk/AOfAYdTA2UoHfa3WBuJTLCKF
	 MN7wUwv3ER2zbByznCFotRpYRY/52AsCyulQFah5ET++0MuYDGmxWpYRKbtOSeh+e4
	 U5egw64ElEnceOceLg4qsNzwp+u22BbcqFnJx/msIQ39c5erM/Ux01iX1Iwrx8wf1I
	 GX51+dmaB8B5/lqFgRmOvxAcS2i0PUHQlJ54t77JTSucv2PRlr3Uti5JjXCtYVlSK3
	 lDXWhIW1ywhrUSWkjNwe3WLiNUS014tA+ahB9HCjnEE+uuPUOtSVtwEGvOVZTH84EN
	 0u65BjLoawHYlllZpm0TYHzECTjk9NyG7iVNwTvLrVvX8ifYBDh+kFIQ30JtaNQiMP
	 GwKx5Ek7xzuXgDWcBJjOhIDY=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::2b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id DDF4B40E0219;
	Fri, 11 Dec 2026 02:21:30 +0000 (UTC)
Date: Thu, 10 Dec 2026 18:21:27 -0800
From: Borislav Petkov <bp@alien8.de>
To: Reinette Chatre <reinette.chatre@intel.com>
Cc: Tony Luck <tony.luck@intel.com>, Fenghua Yu <fenghuay@nvidia.com>,
	Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>,
	Peter Newman <peternewman@google.com>,
	James Morse <james.morse@arm.com>, Babu Moger <babu.moger@amd.com>,
	Drew Fustini <dfustini@baylibre.com>,
	Dave Martin <Dave.Martin@arm.com>, Chen Yu <yu.c.chen@intel.com>,
	David E Box <david.e.box@intel.com>, x86@kernel.org,
	Christoph Hellwig <hch@infradead.org>, linux-kernel@vger.kernel.org,
	patches@lists.linux.dev
Subject: Re: [PATCH v14 00/24] Allow AET to use PMT as loadable module
Message-ID: <20261211022127.GHaxteJ3_4F0yF6jeW@fat_crate.local>
References: <20261019205031.16977-1-tony.luck@intel.com>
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
In-Reply-To: <20261019205031.16977-1-tony.luck@intel.com>

On Mon, Oct 19, 2026 at 01:50:07PM -0700, Tony Luck wrote:
> Requiring INTEL_PMT_TELEMETRY=y to enable AET is a functional workaround
> to enable enumeration of Application Energy Telemetry (AET) events, but
> unacceptable to many users. It results in increased configuration complexity,
> increased kernel memory footprint and inability to patch problems by unloading
> a module and loading an updated version.
> 
> Add a registration function to the AET code that can be used by
> INTEL_PMT_TELEMETRY to provide the enumeration functions.
> 
> INTEL_PMT_TELEMETRY can be loaded/unloaded independently of
> resctrl file system mount/unmount. Perform enumeration on
> every mount and cleanup on every unmount.
> 
> Patch series based on TIP tree x86/cache branch current HEAD is:
>   2c10b3fa5bdf ("fs/resctrl: Ensure default group reports tasks on monitor-only systems")
> 
> Signed-off-by: Tony Luck <tony.luck@intel.com>
> 
> Previous version (v13) here:
> Link: https://lore.kernel.org/all/20260928221509.68002-1-tony.luck@intel.com/
> 
> Changes since v13:
> 
> [PATCH v14 01/24] x86/cpufeatures: Add missing CQM feature dependency
> 	Add AMD64 manual
> 	s/Linux X86_FEATURE_CQM/X86_FEATURE_CQM/
> 	Complete the trio of context, problem, solution paragraphs
> 	by adding the problem statement.
> 
> [PATCH v14 02/24] x86/resctrl: Check if monitoring features are supported
> 
> 	Move maintainer note after the "---"
> 	Put the X86_FEATURE_* parenthetical comments back (without "Linux")
> 	s/monitoring features/resource monitoring features/g
> 	Add Reinette RB tag
> 	Add problem paragraph between context and solution.
> 	Add Chen Yu Tested-by tag
> 
> [PATCH v14 03/24] x86/resctrl: Centralize monitoring feature enumeration
> 	Structure commit in context, problem, solution.
> 	Add note that there is still one user of boot_cpu_data.
> 
> [PATCH v14 04/24] x86/resctrl: Apply Intel MBM quirk from rdt_get_l3_mon_config()
> 	Replaced commit message with Reinette suggestion from v12 review.
> 	Two tweaks suggested by AI commit review:
> 		Be more specific that "early" enumeration is simply
> 		before resctrl.
> 		s/consumer/reader/g
> 
> [PATCH v14 05/24] x86/resctrl: Delete resctrl_cpu_detect()
> 	Split first paragraph into two: context and problem.
> 	Don't list all the fields as a regex.

Reinette,

anything against me taking the first 5 now?

We are cleaning and restructuring the whole X86_FEATURE_ handling in tip and
those 5 do help with the cleanup so if you think they're ready, I'd like to
pick them up now for 7.5 so that I can cross off that area off my list.

Thx.

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
