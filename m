Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868713;
	b=GDVPvx21d/l71nr2HqeAGsGd26TO7Q7VqZhCtJR8oQGhsQTQ/VJ8wNmLvGLnh8eARmK/
	 5GTySsK0tA6+aichRqe0gpBlVh3OJkQZ9Qy9W2B6Ms07opiS4I4x60GAn8+J7OhcU8Z4D
	 +XRhibaZ7727eXgXUGAiI0Vjg6ErW2IePAEac7OOg59XQiifc5nOBrJ0KD0+HUxSoaB1M
	 k5zvo3jz6VNLB5sjABWZZIP55nKkxhD+3T+MYZfzgTKeucFG9HTbmk5YcgtBK3Qt3ZqtV
	 MiL5G9cjOMxPSMIas3ZdCHZZL6Q9hzJzfINYLgCXgnOkIy5bYbsJWdSgqGbNQSRRXCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868713;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kM+uplUSLfX1abEbn1jZ1RtU7clAx/2c/b9uif1CaBM=;
	b=XR+UTrZUcWJOsDeQ9m/JgruDAOvKCLP4GO/xmuiBlGmqBx0jhgNd2BItquCkWvBokknI
	 KJ206/CUwLBieHKoWmS3GkIkQm4ypNzY4Xt0hymub4tfyUcBmqovi7DtJ12LJZuEXrvcY
	 d4NM6xzn1se/EnUkzcF9viCKCrqOHglJncL5DWHG0HFXCiGP8s6jeDZss+Q1N1zbEXFhf
	 9w8yuEDLzaYN2AHMzAI4TswyXeZkl2+6w1u082ols7211tPaRgx1teQ49AqSuxF3x+Vqc
	 MT0rarJc721yGddZLW0Dcq8ZAm1RF15dfzrMBiDBmeulLBYY0OzscugaR+6huGPRgFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ldKejQ3V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D24E3606A31A;
	Mon, 21 Dec 2026 15:58:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ldKejQ3V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F4DC1F000DB;
	Mon, 21 Dec 2026 15:58:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868713;
	bh=kM+uplUSLfX1abEbn1jZ1RtU7clAx/2c/b9uif1CaBM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ldKejQ3VEnaHWD6EB8mSObAQqwV4qXGXDiuG0irgpnk9JsTTBfptQ+nXauPtqaTI1
	 GuNyLOwu+WbeEJca+35+47UO5VrmDn92vYsKWKd66HtHZcCE55gf5dctpu5I5Qo5b+
	 yV0q7l1aqcpJm3BcWLEzVgJmYc72Cbxrg/iLO7t4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable@kernel.org,
	Philipp Plocke <philipp.plocke@delta4.net>,
	Augusto Caringi <acaringi@redhat.com>,
	Mario Limonciello <mario.limonciello@amd.com>,
	Linus Torvalds <torvalds@linux-foundation.org>
Subject: [PATCH 7.3 106/359] Revert "usb: pci-quirks: always assert xHCI OS ownership"
Date: Mon, 21 Dec 2026 16:50:06 +0100
Message-ID: <20261221155108.527100714@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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
 


