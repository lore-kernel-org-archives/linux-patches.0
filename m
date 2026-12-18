Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584038;
	b=PYJy5QVELmJ03ili3NDL8TnLQY/iDA+/IyLVAY0dL6OzGviG2iKc2ObwwJfgaTuC2eLC
	 N/tE7jYjuyF7rTrlq/T4XZeK18pEvPPAKfYu9NtbfCacRm92x1IFmwWsFBJ/coUec8SyW
	 mqRDtFjXd1bC4ydjrpYNnVtM+8xe76JEV1oSJzPMeffaeD6OtBA4W+PvUgU81vfd43e5q
	 hm49wl+kZp2f4HbcGH3kE1/4s2mWcV8wK80liYebv7RXrMQ8qDbh31GyOGANEfq8Knvtd
	 empKFr8q6Bxosxk6gSI7Wu6XUxwvQunB5lp3n6Yp8/04kBXelJH9LGHZtIqsnE+TvDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584038;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=CQxXTq5Qwa2ipQVkNJ61bE8GOmwzh5H82NoEW398FgpFbG/BfoXC1XY31PlPLqLql3ui
	 BVemF+2+KpKpGge9vzT6KzsQCL/WrjbijoDUAuGK+LK8YAP8s+Uhn8YrZ0hDboXhyHfE4
	 DnfKJT5jaNkjRKBJh4vncCFmDy1/qmsPZM84T5BxtDe2BdQzejt3n4w/nD8kCIqNby1az
	 Z6LdRI+4FBOjT2jYS0jiRLgNy01r6qajPBTG8OPF0nVsTEDXCBYLtNqIkRsHppJ3dncy7
	 MkW7ZO+Y1fNQ1zzn3by5PAn3j9wWdwvl78fwCbaaM8UY6GiJaJpToB/+oj/bL6V3tlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 210D2606A32E
	for <patches@lists.linux.dev>; Fri, 18 Dec 2026 08:53:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 210D2606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 9771068D7E; Fri, 18 Dec 2026 09:53:53 +0100 (CET)
Date: Fri, 18 Dec 2026 09:53:53 +0100
From: Christoph Hellwig <hch@lst.de>
To: Randy Dunlap <rdunlap@infradead.org>
Cc: patches@lists.linux.dev, kernel test robot <lkp@intel.com>,
	Scott Mayhew <smayhew@redhat.com>, Christoph Hellwig <hch@lst.de>,
	Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna.schumaker@hammerspace.com>,
	Anna Schumaker <anna@kernel.org>,
	Benjamin Coddington <bcodding@hammerspace.com>,
	linux-nfs@vger.kernel.org
Subject: Re: [PATCH] nfs/blocklayout: pnfs_unregister_blocklayout should
 not be __exit
Message-ID: <20261218085353.GA13020@lst.de>
References: <20261217234806.1576515-1-rdunlap@infradead.org>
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
In-Reply-To: <20261217234806.1576515-1-rdunlap@infradead.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

