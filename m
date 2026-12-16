Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443823;
	b=5iKEaPx6PO5kFA4MbJcLFx4lahWYS1klQh19DzeOc6isVvfpx3onxW4ttOsFjaXwduQy
	 qWOo0UqDMyJCboCyb37lnRNLoJThScWfnCsMnBMLbn/NuBLwdMVVsEXBqz0FefEksy7oM
	 jOUhmgapM3z5RAUfwDMTo4aGWXPKyk5ffFU3G8Jb7//MvP6fJiYcd+83FkAJoxUtskf4K
	 +s3WefBOBc8NnsCQ+hQF5iysmXWxyD8wwiKY1zDA54RrPzvxhBCIQbpw+6P7jx77lwlnx
	 d+DP4Sa3QMX//TlpGdIRmkZzGq5RSoCPCtWvpQm+Np0K4rs2CiUF7V1SBDw9fPGaGdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443823;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4V/1SXinZ48IJnSzCCf7qg6WI1ciRAzgmv0fxl67stA=;
	b=ea2+iWtMztuZQsMlKY7Tgevj6odEaIazT61aqTnonk3W4rtvlEFCXlhBczywhVBV2XgE
	 iXgwhSgp9qpmYRt280GP+X3c8HvVrmQ0ALOzEy7vo138ygaRMHrR+KH4j3O17MjY658MK
	 qAhe2Tt8QuLs2zcJDnHppCxkS8OcaFARAOiTjx9aC+XPLtRC6Bbbw8gpbv8XtfNfHbs0G
	 LHRNv0Zt6y2isC97R+AOVyIntQb8gEEvGDpOLsYnUAMvc4+TGiPKBCWfihfw7Jn7NkHwl
	 i+Rc9eFU4Pm9q5PEX2L/hLz7TMntbSFzOEi+PcaWC03nQGx+SXi0DuMOORD+Ja/Fq2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gekCpfcI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69EC7606A338;
	Wed, 16 Dec 2026 17:57:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gekCpfcI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8C521F00936;
	Wed, 16 Dec 2026 17:57:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443823;
	bh=4V/1SXinZ48IJnSzCCf7qg6WI1ciRAzgmv0fxl67stA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gekCpfcIg65ZSRd7CYub40JHOM+5AzShEaDM9aeEuU3l3LaUdujjITaMKI2mYLVxk
	 kIQV05+Bn8/vT/pklSFM7ZBJVhmrcTjkX0etkGQAU1P6qlrXjkWseIVwrCyY3h0avh
	 wBCikJ9BYq5RWnZBFQra1lv2JWviW49b9IsK1T1g=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Jiri Slaby (SUSE)" <jirislaby@kernel.org>,
	Kevin Cernekee <cernekee@gmail.com>,
	stable <stable@kernel.org>,
	"Claude Opus 5.5" <noreply@anthropic.com>
Subject: [PATCH 6.6 522/631] serial: rp2: remove ports on IRQ request failure in probe
Date: Wed, 16 Dec 2026 15:51:38 +0100
Message-ID: <20261216145308.079811152@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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
@@ -755,9 +755,9 @@ static int rp2_probe(struct pci_dev *pde
 	rc = devm_request_irq(&pdev->dev, pdev->irq, rp2_uart_interrupt,
 			      IRQF_SHARED, DRV_NAME, card);
 	if (rc)
-		return rc;
+		rp2_remove_ports(card);
 
-	return 0;
+	return rc;
 }
 
 static void rp2_remove(struct pci_dev *pdev)


