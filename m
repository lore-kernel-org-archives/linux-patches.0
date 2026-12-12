Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797042736;
	b=Zo/did/Iqkfx6W2mj1S8JAd5twpVBCZARU50zPAsYiygnGdzMxc9M7mCQCPwEFFt4ivi
	 oXAAuleA/fCwjwXOUhob6xkuOdZ7hMA4vdhhzysoeej9Gp5tzimHQZDKHCcc3ZRRqn/X/
	 nK8HB85GWRTPmOV9Djl08yqrS6UwmZ3Boud4WAPqBS1t3BgwTyLiPKL//RBFUakTfaTBd
	 JxeX76pKVeAw8I79yxMpD26HFyHUbnoqDlodWIqlbY2IVEJZW4UJphqqNLuftXJPAyyIX
	 7KDLP4S3a4q8tnc+r2DV9/w/WRk2wLNbI2z0DYoXxCdcldUkHxQ+5sH/r4jyfWPRMAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797042736;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=sFt68vXs2SSMTkZjCMlp3yJxJi4d/R+o2oqntVzdF9c=;
	b=0bE3Kjf39TSonEJhqb2ydYng2gG3ZH+EN6IKgyuznc8k5vH5xX2fOhUGjKbehT8BfCVe
	 s+++UKy7fp1o+PBmEefYXkQvsxuxVJ1CMu0Ca9fPz0I0y2dGL4l3Q2+ZoJys5QXa7ubQp
	 o/Gx6FT1/8JFoVW6S3/Q/6EilCSq8bDHNz2sFO3zTkquq4GG8oJm/+z2VCRxB7ZqKajVc
	 jDXwIE7pfgGtQnE8Gjjq+xPprQlI13IeElXWprsvBrG0iqKBReitIuHCtmboLy+S5HnQ/
	 9qv7wDv7nFUSsxjGAmafRJ3qQeG9elmk6Q94dmPCJzLxko66vJDcz1AyRZXvi3zKk6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=UDeYu1JF;
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B21F606A31D
	for <patches@lists.linux.dev>; Sat, 12 Dec 2026 02:32:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B21F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=UDeYu1JF
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 741FB40E0244;
	Sat, 12 Dec 2026 02:32:06 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id 5aCn1oWYSmOf; Sat, 12 Dec 2026 02:32:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1797042723; bh=sFt68vXs2SSMTkZjCMlp3yJxJi4d/R+o2oqntVzdF9c=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=UDeYu1JFCLziU69+Ejx3SWBy6fqW+qfraEnUpOBwWd7GPWIfw0isO/qyyEWuP/JnA
	 muppLOazg85M1+7WiCS7Ogj9SffDOMmswryHY+4VM7yjPwSxnkHpzXeNTQxsylCosH
	 yOnngz2z7F0Hqp+0ZUbMiZLm03t1EC0HtsWBwTeEkeR7ize/T3eKzKZhY84/aXcEq3
	 /xkFsptBSBPplojvIIEYZLAEOrJ0bZVb9+fDSgTjwDgp1W29WD8pT+1o70fmsDXNQT
	 S/jDJSLjKaza67RGZnrlZ6jUz/6mhaKHN+WMG/ahLmJONPAkEdk2dLsvuonrgciceR
	 wQKX+GtYcLjY87jgzpUh3HKyBbnLoVawel3o7IN5gdXIbePxLlecBw/6SJ7s6ZGdj2
	 zdGQPz2Hv3WOTpL0kFh6crrEukpOWpNl9xbq9Kpo6qVBtwHm45ugUPUhErnV5KCXlO
	 zYIviNFSRM8U4lqv50SDpG4s+l+G9EuI63Eh4UGpvY8Igqpgg6HBNg8PRG2qYTNUe0
	 0uCca7IJyQN+o5a3wF7NvWtwEvqMnxjOQRNQ15O70jnwnbBzRF7WOSioMOWKFx07Fj
	 UzQFhNzrCZJY7d7Uf+DMAhvskawUJlOF5vZK41kPdiiwFhukLjE5il8BNYBZCmwuR3
	 mfnjSzcfmbdFc899FPufrY9Q=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::1b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id B43BD40E00B8;
	Sat, 12 Dec 2026 02:31:47 +0000 (UTC)
Date: Fri, 11 Dec 2026 18:31:44 -0800
From: Borislav Petkov <bp@alien8.de>
To: Reinette Chatre <reinette.chatre@intel.com>
Cc: "Luck, Tony" <tony.luck@intel.com>, Fenghua Yu <fenghuay@nvidia.com>,
	Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>,
	Peter Newman <peternewman@google.com>,
	James Morse <james.morse@arm.com>, Babu Moger <babu.moger@amd.com>,
	Drew Fustini <dfustini@baylibre.com>,
	Dave Martin <Dave.Martin@arm.com>, Chen Yu <yu.c.chen@intel.com>,
	David E Box <david.e.box@intel.com>, x86@kernel.org,
	Christoph Hellwig <hch@infradead.org>, linux-kernel@vger.kernel.org,
	patches@lists.linux.dev
Subject: Re: [PATCH v14 00/24] Allow AET to use PMT as loadable module
Message-ID: <20261212023144.GEaxyyEAUmr7bhBbdE@fat_crate.local>
References: <20261019205031.16977-1-tony.luck@intel.com>
 <20261211022127.GHaxteJ3_4F0yF6jeW@fat_crate.local>
 <e04d4108-7d97-47b5-ad27-ca3758c6f178@intel.com>
 <20261211175139.GDaxw4Kyc8bf5z0sac@fat_crate.local>
 <axw_cRam-BZt4V--@agluck-desk3>
 <5ad24bc7-9c7e-4e3e-b2f3-83565ef44f3b@intel.com>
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
In-Reply-To: <5ad24bc7-9c7e-4e3e-b2f3-83565ef44f3b@intel.com>

On Fri, Dec 11, 2026 at 01:32:29PM -0800, Reinette Chatre wrote:
> I doubt that this can be justified as cleanup since it also adds two
> defines that are unused without the series it was picked from. Up to
> Boris, of course.

Easy: I'll zap the unused ones while applying and you guys can add them with
the first user.

Thx.

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
