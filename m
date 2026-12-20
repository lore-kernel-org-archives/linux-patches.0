Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797733155;
	b=hJDGjEIxDZO6pH6TLeauAMUbz9HTeFr8cVbI/GmLzUn1/Xrkq6IhrTQ/5iG3+M+rsyvl
	 yyDcSjFlfLOH0sZRuA8eJzT0dcPi2NZ4+dM4yNT3CBHGYcA9+0lklzXb1CAbIoTdFum9l
	 3YpB1Gs79jTU80oGO//vZYtPVOlehPYt7x4/UGCb5CDRPe0URvzsbutkVc3vZavTjK8Rm
	 jU3F053zmiq6PimR7eQZYtkU8LlLAJLOV9yNMSWMh0n01SjsNIRMN8IZcARUehFj05JFi
	 RUZ2KaPRp+HtcSXQOxGThEVDVgJrqjIXVw/t0a6cy5VAVofJfJUDWGPhP9D66vzQV0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797733155;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=NeeNoRa3IVcsyjYRiSXReynuKmyBfdvzZuz/1UVQZxo=;
	b=4q4s2jtoUU03fwKtNu4kKD/7PUosE+DrCQj+1+CHc1UL2ct3dbei5oErtPF+zkoyFSPM
	 XX7hnaESx0T41uvqvBUgAPR9lCNeLjf2iZ0ZHKUTdB5x/sb1EohaMGoKOKWAz+zs5XB9x
	 VxKQaK3gj/xf62QD6M7PhHE1bFggc+zUExwp79jCLIcwEhoP9xo3M6R9qb/pEMyukTYaq
	 aba96dHBlU68jcg02cv9AZj9UzEo6wP6LCbHl8fOghPSy7ld1liARTDokjyP9lexhPYud
	 SK9NTWWK7myQBA/ksPffGO5zvPEnRcfYDJE6wWIhnFrk7MmhA2cYeJNRg0yZtp6t4zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TK2RxEdp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE626606A339;
	Sun, 20 Dec 2026 02:19:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TK2RxEdp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB6FC1F000DA;
	Sun, 20 Dec 2026 02:19:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797733155;
	bh=NeeNoRa3IVcsyjYRiSXReynuKmyBfdvzZuz/1UVQZxo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TK2RxEdp8EtxuhUue77FpZApr1WPKFZb89N+kt0vZe6QuiFj38exe4KWEOkzjMutB
	 AfcEaDggV+wOSC9YllKXhQzek0vQ+D0weoVngqGS/uxQhgE644u2q5r+MkX33fvwwC
	 aCLvX8cpSpr0KlwjCAxbU22TKJ4AUA6c286K0GjwIATtvT4X2F5Z8Vxoi4+2DjYUlQ
	 XHZfpGjCCnFKIXNXhlCMAV48f5ak9U6Dn3tX/34/bsx7PXOFjhWLbS0Puxb4ko1XgV
	 KmFCaxaoWuRtsPY5g7E/OwRUU3amn8Yad7LrHyCPcfpIXPMzMdTXk1xUgodKJ9vrsr
	 B8H72ygCEHPhg==
From: Sasha Levin <sashal@kernel.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	patches@lists.linux.dev,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
Subject: Re: [PATCH 6.12 422/747] arm64: pi: Add an ISB after mapping the FDT in the initial ID map
Date: Sat, 19 Dec 2026 21:18:42 -0500
Message-ID: <2026-12-19-1-daily-reply-0029@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2c9acd14-dce8-4405-bc35-38e4dd2f809a@oracle.com>
References: <2c9acd14-dce8-4405-bc35-38e4dd2f809a@oracle.com>
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On 12/17/26 19:50, Harshit Mogalapalli wrote:
> early_map_kernel() calls fdt_path_offset() before that optional LPA2
> remapping, so the added barrier cannot protect the FDT reads, even when
> LPA2 is selected.
>
> Lets drop this.

Right. The 6.12 copy already went out in 6.12.123, so I queued a
6.12-only follow-up that moves the isb() to the end of map_fdt(), after
the dsb(ishst), where upstream has it, and removes the one in
remap_idmap_for_lpa2(). 7.3 and 6.18 have it in the right place.

-- 
Thanks,
Sasha
