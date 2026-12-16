Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445433;
	b=lrqOrqbGwwyAJ6TCcfy22axm416QCJeXTw3Fa01Db2YEhMiOXirALGs9uIEF9PyHEE3I
	 HBnLgKXSApL2piGeMRM7kgIQLtGMg8+ZylSCWK7o2XVRgqilN1rdLllZf0d2qbQgq7k/6
	 2d0yuWqpoya5IGWB7f0hxPLl851Uvand6ozTVa8/HxLE/U1364e0tYG5mLtxGybzwkn7Q
	 oMvifyi0iaKqeHYtOV8hJ1xrz8WULSPHEmgXfpXsXge3NZarMp6UfWYuDO3K7cHuwNmkf
	 HdF6jBqaRCUPx+odNPNB7HJbn5fnZoMx/rNFptCWtqe0fAgD8QiVxraYrixiXpdKANA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445433;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LB6Ob8Q0XI0UDORT+L7DyHNlIffdS/tWEpasIZBo0qk=;
	b=QLiznG7xKD/fSfsQ9fQ3d9wtHM+jgYLWSeh47c+/z5emSWRz+NsVLeU6Iav90f3D9paf
	 7QuH8ju2TaEFMkpIqZFm/aUOc9fpzUOCz6iiZd2Ur6BPYY1kRDYFu4iaxFfqPnx4HIWzf
	 jlg61XyrqVxRG6u+LPC+zc4CINMMEy4s7Z+N3dWUPub7a8uTkiSfAzPmJzM3q1y7KGwa7
	 wUXbOK3xHKbMT7HXTZK2Z/MltWbs+J5d814DjZp6bJCxs9h98MWzi9B/cb6zJ5MfIeCPr
	 5Wv6972twiq56Ytg2viw3oy3JnOylMIrWHJSXBqbKxlKKzpjxlevIWoXHRPPAOZAi7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HMRthtGq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D82DF606A326;
	Wed, 16 Dec 2026 18:23:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HMRthtGq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 378DB1F01565;
	Wed, 16 Dec 2026 18:23:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445433;
	bh=LB6Ob8Q0XI0UDORT+L7DyHNlIffdS/tWEpasIZBo0qk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HMRthtGqQIcIfrDU054GkvfpW4h8KLILp+nVMXyYC5dZ0u6fsBZGpyKB3IAmb8K+U
	 /QUc5TfACfaH2JCQTRKXHrXy7DroSM34JeBMT3yxlypjDC4CFZYyzD5cQ14L/hZhMm
	 Eri8QjdTOt7Yy4xEhkYXPMuP+1hgEDoeN2Z56QwY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Jiri Slaby (SUSE)" <jirislaby@kernel.org>,
	Kevin Cernekee <cernekee@gmail.com>,
	stable <stable@kernel.org>,
	"Claude Opus 5.5" <noreply@anthropic.com>
Subject: [PATCH 6.1 460/540] serial: rp2: remove ports on IRQ request failure in probe
Date: Wed, 16 Dec 2026 15:51:57 +0100
Message-ID: <20261216145258.986778993@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Jiri Slaby (SUSE) <jirislaby@kernel.org>

commit dd590dea30fb33bf016ad1302e56cccce515f946 upstream.

Since commit 016002848c82 ("serial: rp2: use 'request_firmware' instead
of 'request_firmware_nowait'"), rp2_probe() loads the firmware and
registers all the UART ports (via rp2_load_firmware()) before requesting
the IRQ. But if devm_request_irq() fails, probe just returns the error
and leaves the ports registered with the serial core.

rp2_remove() is not called for a failed probe, so the ports stay
registered, pointing to a card whose devm-managed memory (card->ports
included) and iomaps are freed. Any later access to the tty devices
then results in a use-after-free.

Call rp2_remove_ports() when the IRQ request fails.

Fixes: 016002848c82 ("serial: rp2: use 'request_firmware' instead of 'request_firmware_nowait'")
Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Signed-off-by: Jiri Slaby (SUSE) <jirislaby@kernel.org>
Cc: Kevin Cernekee <cernekee@gmail.com>
Cc: stable <stable@kernel.org>
Link: https://patch.msgid.link/20261125084059.84951-1-jirislaby@kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/tty/serial/rp2.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/drivers/tty/serial/rp2.c
+++ b/drivers/tty/serial/rp2.c
@@ -774,9 +774,9 @@ static int rp2_probe(struct pci_dev *pde
 	rc = devm_request_irq(&pdev->dev, pdev->irq, rp2_uart_interrupt,
 			      IRQF_SHARED, DRV_NAME, card);
 	if (rc)
-		return rc;
+		rp2_remove_ports(card);
 
-	return 0;
+	return rc;
 }
 
 static void rp2_remove(struct pci_dev *pdev)


