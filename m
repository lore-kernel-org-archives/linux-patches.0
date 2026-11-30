Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.194.8.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796024388;
	b=JIidtnFj3LCowMWZLsBDPdchFF0danzId4x03kqbnGEY95/ACvfs1unC6ki5klnackzK
	 6oryIbVwZyaAl8C2swMVncZq6BL562DbQCtdkx8jwO6N5P/uSDzkUpVs+LobiHEzJeHZu
	 /t6rG2JmtGCZomRMqCHw9OcENV2qhK9qzS2TxKW1C9ZImhr9Ko90eK9ln/kws5qS9DmN9
	 f6ioRQLHBYsVil+WJU0hlbQFTHBQ7hhoM0vivEWM3KZyUAwBkIDMCff90kTQ0R91JXp00
	 RhF742PaZo1DGz5d0gPqwF53fVF7LFFJJmLwdFznJ8AWZcZmdHbankdLNHqPL2mVFIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796024388;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=Zu7h1iQ6VGGlq+tn+rfk7U6StWT+eiVQfo/nnVU7DBk=;
	b=2g0RHA3pA3aDfhyYimf6XLFiuBVnzmdD/U5nM0p4SuEMD777UkIRNf2eDXO4DbgIDw9f
	 zP5oOYle3HnNBb23/a7KbR7+zWdMmMxLPCviyvOa+3KpWZlpDuJoW/VOcV/TC5PUypOd5
	 Wn8zvz4OsJy1kzez3rv00DAV3nQ2PACwc2VGhiwXsDEorsX3uAISJeLXur15HsEdgQqc9
	 h4k8cAxvyrJS2nElzc9MqW7gaf4leAQJScVL8DN72/yxf/c8zNy8HlF2kF5QpUw0wFIsf
	 z5Ur/aUdqf5qHA3lNBuAmgkMypYgJDglNweP6C+2BtfemvLS3hTfL7we/Y5Nq+LjSmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dolcini.it;
	spf=pass smtp.mailfrom=dolcini.it;
	dkim=pass header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=xs2PHYBZ;
	arc=none smtp.remote-ip=217.194.8.81
Received: from mail11.truemail.it (mail11.truemail.it [217.194.8.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D134606A31C
	for <patches@lists.linux.dev>; Mon, 30 Nov 2026 07:39:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D134606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dolcini.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dolcini.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=xs2PHYBZ
Received: from francesco-nb (248.201.173.83.static.wline.lns.sme.cust.swisscom.ch [83.173.201.248])
	by mail11.truemail.it (Postfix) with ESMTPA id 055CF207D5;
	Mon, 30 Nov 2026 08:39:36 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dolcini.it;
	s=default; t=1796024377;
	bh=Zu7h1iQ6VGGlq+tn+rfk7U6StWT+eiVQfo/nnVU7DBk=; h=From:To:Subject;
	b=xs2PHYBZialqQcG212T34uq4uXm5R1B4uprjwX4PMyRZULOL9Q2dimB1wLN3LVwAS
	 ghuk/jxfxdn9KqdXvpKA86Uzbmo07YQ4hpEWg60RqqLZ3DiIi7i22sSl+lYCcA++LX
	 93RsO35LYI6/xyITLbClYKzZcdTqsRJvtzAESqmyDq2ONA2Uee0Q7U3Uw2BsKovY3V
	 7O8RjWXtg0j6nnIRVdibxzH1TLKQoCqnQfsyJSxlhyiNios//xq2DQ1+3sbfIDJmC0
	 EbiiNpZ0ZIZXAHH7lGJy45qGDGZi4A40gYGudlnCCz7lh+nDrPZ6wdV+muPRRjfN+M
	 n1CXdhhusrg/Q==
Date: Mon, 30 Nov 2026 08:39:33 +0100
From: Francesco Dolcini <francesco@dolcini.it>
To: Matthieu Baerts <matttbe@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org,
	patches@lists.linux.dev, linux-kernel@vger.kernel.org,
	torvalds@linux-foundation.org, akpm@linux-foundation.org,
	linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
	lkft-triage@lists.linaro.org, pavel@nabladev.com,
	jonathanh@nvidia.com, f.fainelli@gmail.com,
	sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org,
	hargar@microsoft.com, broonie@kernel.org, achill@achill.org,
	sr@sladewatkins.com, "Michael S. Tsirkin" <mst@redhat.com>,
	sungbyeongchan <tjdqudcks0424@naver.com>
Subject: Re: [PATCH 6.18 000/990] 6.18.66-rc2 review
Message-ID: <20261130073933.GA8078@francesco-nb>
References: <20261126105725.767748294@linuxfoundation.org>
 <100e9459-ac70-4a3f-aed3-eefa395ebd78@kernel.org>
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
In-Reply-To: <100e9459-ac70-4a3f-aed3-eefa395ebd78@kernel.org>

Hello,

On Fri, Nov 27, 2026 at 05:27:02PM +0100, Matthieu Baerts wrote:
> I guess this is linked to one of these three patches (which are linked)
> 
>   virtio_ring: code cleanup in detach_buf_split
>   virtio_ring: factor out split indirect detaching logic
>   virtio_ring: use shadow flags when detaching split descriptors
> 
> They are the only ones modifying drivers/virtio/virtio_ring.c I think.
> 
> Do you want me to investigate more?

They are broken, and got removed from the queue
https://lore.kernel.org/all/2026-11-26-1-daily-reply-0020@kernel.org/

Francesco

