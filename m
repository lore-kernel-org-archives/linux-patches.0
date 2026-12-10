Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911407;
	b=OIP8O2rlUAqW4VEaFWsYhb5XLBe1j4CEquvMLK4vukxXOfI4pFEzowfLoUAyEQ/043++
	 6RFEwaMVQGU8hI8fSTuQ/S+utYvn+1o9WKElcJ0I4KPIcsLIBNEp4w7+XeVnQZmbYlFSZ
	 INsxy6u5l8fxdjNWVF/0wR3IS+A9D9gOU7xdpcH5s0/V/DrKquEJAxLtadtmsmOcygJ68
	 7tT8GN6z01GS62TwbwkPHfKAOIQ9de4UZJcNjmYwGmaLVb7q6i876/5rAIUlJs1agoWFd
	 IT8l9V54e6oUaZakCQwo49wHjfLtNS/oZ68jXPxALBwn+BZfMSGf25Rw/52srAyhdIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911407;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/L8b2vjJlCDyciE5FDS3V5QIEZdfKZhp3AKblE7dfVo=;
	b=fKgR7ibRJzyLXh7c5ew1tRTcIUlFVY7qYdY/vPTxP2ejLdIWtoG2a/vWWBClDPAJj/Ju
	 WOq6m3NVernCAb2V93XBp8t43vie49OCB5mif/DTUeTRvmsP1De/NEUtgH3CBxQ4PG/UE
	 JRfU/07pdc7EgLqN7+xbBMHA2/O7mhRtitZKIawYhfBwpvK1RbTrknZe9LPxWExL2FpXb
	 xspvz44AAGJkLCXO3LYSKV8DGSVwZRMlBGDkNrEHonyucy5LUjE7ovTAYQRfrGRicvP3r
	 //ZVEQC5YuRuUtbt4mOPsUpkFnH2o8HIl3yjjIVCTjxwddbEm2LFE40v2Lti8Jb/wuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aST5ofzL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10063606A334;
	Thu, 10 Dec 2026 14:03:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aST5ofzL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64AB31F00A04;
	Thu, 10 Dec 2026 14:03:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911406;
	bh=/L8b2vjJlCDyciE5FDS3V5QIEZdfKZhp3AKblE7dfVo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aST5ofzLAJ0uB9XvfEz+P50QPwq3VoXEYCWPQdoYrZP4uAjBm0E3Dze50W1r8ExQj
	 kjwcrCY2Z1ZihL17CKyyEPlp2n15tXuj7vR1RtHZ0N6PAZY4xHDdza+iIotvX+la6b
	 qQmsa+504gQJp7VqeqY5gYY8NShzSq6cf9f6hZWs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yazen Ghannam <yazen.ghannam@amd.com>,
	"Borislav Petkov (AMD)" <bp@alien8.de>
Subject: [PATCH 7.3 448/509] x86/mce/amd: Fix bank lookup in amd_mce_usable_address()
Date: Thu, 10 Dec 2026 14:39:55 +0100
Message-ID: <20261210134035.214685987@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
User-Agent: quilt/0.69
X-stable: review
X-Patchwork-Hint: ignore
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

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Yazen Ghannam <yazen.ghannam@amd.com>

commit d734667216e3fe13f0d81231f0e5691816ec42f4 upstream.

amd_mce_usable_address() reads the per-CPU smca_banks array at index m->bank
on the running CPU. The index is not checked, and the bank belongs to
m->extcpu, not to whichever CPU is decoding.

m->bank is unbounded here. apei_mce_report_mem_error() sets it to -1, which is
255 in the u8 field, and apei_smca_report_x86_error() takes it from a firmware
CPER record (BERT or GHES). Both reach this function through the decoder
chain, which runs from a workqueue on any CPU. Bank counts can differ per CPU
on SMCA systems. So the read can land past the end of the array, or on a CPU
where that bank means something else.

Use m->extcpu for both the bound and the lookup. A bank number outside that
CPU's range makes the record inconsistent. Don't act on such a record: report
its address as not usable.

Fixes: 821f5fe4dbcb ("x86/mce: Add support for physical address valid bit")
Signed-off-by: Yazen Ghannam <yazen.ghannam@amd.com>
Signed-off-by: Borislav Petkov (AMD) <bp@alien8.de>
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/20261123232701.1923094-2-yazen.ghannam@amd.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/x86/kernel/cpu/mce/amd.c |    5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

--- a/arch/x86/kernel/cpu/mce/amd.c
+++ b/arch/x86/kernel/cpu/mce/amd.c
@@ -837,7 +837,10 @@ bool amd_mce_usable_address(struct mce *
 			return false;
 	}
 
-	if (this_cpu_ptr(smca_banks)[m->bank].paddrv)
+	if (m->bank >= per_cpu(mce_num_banks, m->extcpu))
+		return false;
+
+	if (per_cpu(smca_banks, m->extcpu)[m->bank].paddrv)
 		return m->status & MCI_STATUS_PADDRV;
 
 	/* Check poison bit for all other bank types. */


