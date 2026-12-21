Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869505;
	b=d1yKn+ZZtBja9Iw1ZV7bMYFD6NU+421PpTJrG3OG06rad6eoOKLhuYND7ocAkKjWMvE7
	 mnf1W5IJZneUd6dIxFIhjBQ4fpVE7wPh0Po+baadnrlrNYv2Tq+wGbLWVwVYPwHUsi+We
	 ehJjARFjeb7r7TzfaNkbvnoMfpVpQmpiPqRwOGNUiagd5N0BH6sbE9NuRWtGvNDDkfsLU
	 g1zeqGEO8/q7HGan4bawPWezYiT9OlxAbEmwQASsu6a6fhFnDrEBQxMUFRZV263P+x0QD
	 mCMUC40Osc7iK0C5keBR/4082qmnCThosXyPqcbNeR06UDt+EQx8S5a5UjkgDVHejdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869505;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=v3LHG3htuqI2Q/dBzEqSAyoEJZERJiJZSgCcaHktJV0=;
	b=WPvHlWrM8HdVYXFNM/3T6azljufIt2caWQANGgYxf0Hp4OYdgldphmTuDZCkQIWGsMM8
	 Wbiic672hYTnWoyvrkuCIi5Vg4LVJM8b8wUFbCmvsTEHye8UlOPOsPXGfUWvhA/79FZJ6
	 /aRzSZYquXiiDTlTR8vtlNtQkRE8+U3FU7HbpFHb84umnen4RTc+331OlSrYsaMjcWDU7
	 XU2kUl+j0Oo3o2m8cIsch6HKSq3+8YyIR5FNyypCPSC7AtauvxGn7ws9CCG4fwy/5sBL8
	 jlEojp+hDjN0sgbfzzMKFYlvHttwHR24rDi1fSQaJR757xuIzUnIkXhp888w7Y+nTwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UDBb3LEP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4BCC606A33C;
	Mon, 21 Dec 2026 16:11:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UDBb3LEP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44CF01F000DA;
	Mon, 21 Dec 2026 16:11:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869505;
	bh=v3LHG3htuqI2Q/dBzEqSAyoEJZERJiJZSgCcaHktJV0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UDBb3LEPWwKCjQ7n2GWU9OPIj8hzlWl7EFf2vHEfvMCdWFD4Q9//0pcMWnjaSTAKA
	 avIDegmeP9QUv5X+MFrAGaMSNJEFWwwdiZRReIf9H6Je6bAiItraWJ1jLAp8t032GX
	 IBGkjZkBLM/5VWzofLUdO/FDbC2Fjmwl0onyGV3Q=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable@kernel.org,
	Philipp Plocke <philipp.plocke@delta4.net>,
	Augusto Caringi <acaringi@redhat.com>,
	Mario Limonciello <mario.limonciello@amd.com>,
	Linus Torvalds <torvalds@linux-foundation.org>
Subject: [PATCH 6.18 062/336] Revert "usb: pci-quirks: always assert xHCI OS ownership"
Date: Mon, 21 Dec 2026 16:50:03 +0100
Message-ID: <20261221155104.768830290@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Mario Limonciello <mario.limonciello@amd.com>

commit b8aedefa151e1ed1e9bfae116f751307173fa179 upstream.

This has caused some unexplainable cases that the system warm
resets from S5.

This reverts commit 5550405351199fe78f4a3cd606c07f5ad7220e1b.

Cc: stable@kernel.org
Fixes: 555040535119 ("usb: pci-quirks: always assert xHCI OS ownership")
Reported-by: Philipp Plocke <philipp.plocke@delta4.net>
Closes: https://lore.kernel.org/linux-usb/323f7fe3-6fbf-45ed-8665-313753e45dd6@delta4.net/
Reported-by: Augusto Caringi <acaringi@redhat.com>
Closes: https://bugzilla.redhat.com/show_bug.cgi?id=2596433
Tested-by: Philipp Plocke <philipp.plocke@delta4.net>
Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>
Link: https://patch.msgid.link/20261215-usb-xhci-handoff-smi-v1-1-3588c433ee8f@amd.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Linus Torvalds <torvalds@linux-foundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/host/pci-quirks.c |   13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

--- a/drivers/usb/host/pci-quirks.c
+++ b/drivers/usb/host/pci-quirks.c
@@ -1201,11 +1201,10 @@ static void quirk_usb_handoff_xhci(struc
 			 && pdev->device == 0x0014)) {
 		val = (val | XHCI_HC_OS_OWNED) & ~XHCI_HC_BIOS_OWNED;
 		writel(val, base + ext_cap_offset);
-	} else {
-		/*
-		 * Perform the standard handoff and leave OS ownership set to
-		 * keep the BIOS at bay during subsequent suspends.
-		 */
+	}
+
+	/* If the BIOS owns the HC, signal that the OS wants it, and wait */
+	if (val & XHCI_HC_BIOS_OWNED) {
 		writel(val | XHCI_HC_OS_OWNED, base + ext_cap_offset);
 
 		/* Wait for 1 second with 10 microsecond polling interval */
@@ -1220,9 +1219,7 @@ static void quirk_usb_handoff_xhci(struc
 			dev_warn(&pdev->dev,
 				 "xHCI BIOS handoff failed (BIOS bug ?) %08x\n",
 				 val);
-			writel((val | XHCI_HC_OS_OWNED) &
-			       ~XHCI_HC_BIOS_OWNED,
-			       base + ext_cap_offset);
+			writel(val & ~XHCI_HC_BIOS_OWNED, base + ext_cap_offset);
 		}
 	}
 


