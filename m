Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=143.255.12.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796147493;
	b=dONS1KL5HTzSoNj2CBYqn+KJPZnnHojlP5Z57s/mL+wy1u5RpLXNmd+ISjvYbH4iH+Bt
	 /v2yghJ8DjP+gPjHD6o0YZCC7HwWArP9cH3yjlFV1BAYGrt587nQts+QId62bB/7yv/Qz
	 VrQ97bppHd9bFUXw5IDq3ZbtE4MKWgJTJrMQIM5iE6ed2eUO9Empz73UdtuY9UgzNOrEn
	 LeRIvhlCdUdFSAjOFz9oLVL2DHYMAgubIQJ37niEMB5XNyb3SLRizSSV95KNHo1slnicp
	 PV063umzdd1HyrQdbUNiM1q94qlspWu3viozB9va4HSG+sC3kWtbw3B6fVmPm5ELphg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796147493;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:Date:MIME-Version:Content-Type;
	bh=AiuLAgYMTKPJ9oB3D2AtT2EGR8xBD1wPSynSLCXaccs=;
	b=sA9BBXev9EartLaEGgftsRl29BlZA2q7KNvqbHZcVAmysGZ47xt4iN11NkkdE0iXRDmJ
	 LqNVvNrV5rvsoT5aN6QjxHDpk99ZAiMpT7Z7cRmqxw+W6YCGZmPfohdPa8vX2n71pyJmH
	 3JcHFN0gh2TVRD/gFF8FUS9HjEYFxVhQuHN9gu85evqzyQEB3ftAOedf7KW4sfDCNyudH
	 7LkMtxLVm2oh2vpnjeysTBykblLxDE6ygHF6bJT0yTbnxAa3gfdOfsEXYK+bMQFtceZLl
	 7y6q62hvl3VGaSBebImH+vujIzhGxxMMuq8oVdCh0rfUT3AbA24x0CGOcF2oJ3zAf5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=manguebit.org;
	spf=pass smtp.mailfrom=manguebit.org;
	dkim=pass header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=QuzjILf4;
	arc=none smtp.remote-ip=143.255.12.172
Received: from mx1.manguebit.org (mx1.manguebit.org [143.255.12.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83B5F606A327;
	Tue,  1 Dec 2026 17:51:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83B5F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=manguebit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=manguebit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=QuzjILf4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=manguebit.org; s=dkim; h=Content-Type:MIME-Version:Date:References:
	In-Reply-To:Subject:Cc:To:From:Message-ID:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=AiuLAgYMTKPJ9oB3D2AtT2EGR8xBD1wPSynSLCXaccs=; b=QuzjILf4XJ36v4THYiD/neh4wX
	gKFnx+qsKfWcq/p21AYwVNMrw4mzXRrDt6c46a48OH3ByVUq1u0jiYhQg9j+7u0xnINJ/NauT1Qif
	dDBjp9co00sqOAk+uqSbt2VXC6w4BYI9BO1YQs9RJ/A8Dzy8/Alr05kEQCWCbk+JEYmeHMOcipZrp
	xVgIAXQGE9OHFrfKvXQs1WF30CQrA8AN0cRMfqUxRZnOYiv2FRLQVujqvraVzXwkn6phIeFBROsS1
	ApbZwL6TrP4OVsRBOye+mH1XLoxzJwYpfUf1wWMxSburhYnEI9dKk6+RzVPLAlYZizBen66/lSt+t
	YUYkIS7A==;
Received: from pc by mx1.manguebit.org with local (Exim 4.100.1)
	id 1xYS0e-00000001Pbg-0KXc;
	Tue, 01 Dec 2026 14:51:20 -0300
Message-ID: <e00a90a7e1c42fd6794597ba3e0f91a4@manguebit.org>
From: Paulo Alcantara <pc@manguebit.org>
To: Randy Dunlap <rdunlap@infradead.org>, linux-fsdevel@vger.kernel.org,
 patches@lists.linux.dev
Cc: Randy Dunlap <rdunlap@infradead.org>, Christian Brauner
 <brauner@kernel.org>, David Howells <dhowells@redhat.com>,
 linux-block@vger.kernel.org, netfs@lists.linux.dev, Jonathan Corbet
 <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 linux-doc@vger.kernel.org
Subject: Re: [PATCH] iov_iter: fix bvecq documentation warnings
In-Reply-To: <20261130214518.505775-1-rdunlap@infradead.org>
References: <20261130214518.505775-1-rdunlap@infradead.org>
Date: Tue, 01 Dec 2026 14:51:19 -0300
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Randy Dunlap <rdunlap@infradead.org> writes:

> Use "@flags" to refer to the flags parameters. Avoid "*flags" since that
> causes warnings.
>
> Clarify the Return: results for success or failure.
>
> Fixes these warnings:
> Documentation/core-api/bvecq:259: fs/netfs/bvecq.c:65: WARNING: Inline emphasis start-string without end-string. [docutils]
> Documentation/core-api/bvecq:259: fs/netfs/bvecq.c:138: WARNING: Inline emphasis start-string without end-string. [docutils]
> Documentation/core-api/bvecq:259: fs/netfs/bvecq.c:143: WARNING: Inline emphasis start-string without end-string. [docutils]
> Documentation/core-api/bvecq:259: fs/netfs/bvecq.c:195: WARNING: Inline emphasis start-string without end-string. [docutils]
>
> Fixes: ca90a27f2d94 ("iov_iter: Add an API document for the bvecq structure")
> Signed-off-by: Randy Dunlap <rdunlap@infradead.org>
> ---
> Cc: Christian Brauner <brauner@kernel.org>
> Cc: David Howells <dhowells@redhat.com>
> Cc: Paulo Alcantara <pc@manguebit.org>
> Cc: linux-block@vger.kernel.org
> Cc: netfs@lists.linux.dev
> Cc: Jonathan Corbet <corbet@lwn.net>
> Cc: Shuah Khan <skhan@linuxfoundation.org>
> Cc: linux-doc@vger.kernel.org

Reviewed-by: Paulo Alcantara <pc@manguebit.org>
