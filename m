Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443671;
	b=Yf+q1bj/vbNru8IWPAqVkpfTQIvfo1e4wh3IfbCp6bi/oc703rwsQ8WB1+1qvZhgEIx/
	 EC1FfR+GUMHdvyz8bY2VZis8CwklDbSE/d0/Z9w4ybeGvf67/EOEW1CNCHd17bbDqjrAN
	 6nTq307J1gUpgosRG//xQ9Ta29eV5uHh+LH/rxbF1Xn7rmN4wHARwoSnHdqHZubM+g0bx
	 OoqKPFt0NJcRVL83F8NIlXJ64y+qVILrAwU+pmmwoBh3RxvFqzt6yGdz/JPisdFXZztaL
	 51KPJhstwSPUGVQVXpZomnBxbEPmW76gId/z3OoxeppW76XxFWHrQo/7GSDyspHEi5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443671;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=3y5n9Z8pIvls5+xBoZu5jNGCpufRfm19QCxaFtqmaT4=;
	b=UOMAuPtpdTEZKdMEPo8mACxQdxIAG0UcJ0PeI06tMQ0W0ZJmcpEFby+HRN8oRVcmRU+M
	 L5nF+y7tTfedM/jNLOfUqUZj3ElMDg94kuDNzVOt+3X0FmV5/B5+bqQ0xGcoXRDz2Yb2j
	 TCGR7v0hD7aep7M31k9O1Gvdp4p44abl7/7T+kjl5nDXwfguUYVzoLB/w53sJhk65A8fK
	 CoO7Zj0IOxPF2GXAu3l89kn80PS6TyZFWg2V3LdYt0SYezbDAWgVoaTyOSKVvVeqQDzSV
	 qhNnp0AcAkPArV/iCKWrsV2OEYEyMWwy9E7B7l2lkzcI5iJy9rsQhi08UpDDukTlXbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="Y/29kY3g";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0B00606A324;
	Wed, 16 Dec 2026 17:54:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Y/29kY3g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D36E01F01566;
	Wed, 16 Dec 2026 17:54:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443671;
	bh=3y5n9Z8pIvls5+xBoZu5jNGCpufRfm19QCxaFtqmaT4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Y/29kY3g9vE+coOGlmO83gZ7W8EmR3QYo5OT3Hnsb1CsTiVLKlAzqqPew9D3SkcNN
	 g3e9zfea+6dsRnuqIphTPEzIOdPjy4dmp+c5VYFOIf8tStlGMAeI0NXqYhvEbbhzYZ
	 wzuvk9jYupDzGDZLnFRt4dP648Uexb/fiax7WxFs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable@kernel.org,
	=?UTF-8?q?Petr=20Krac=C3=ADk?= <petrkr@petrkr.net>
Subject: [PATCH 6.6 469/631] usb: cdc-acm: Restore CAP_BRK functionality to CH9102
Date: Wed, 16 Dec 2026 15:50:45 +0100
Message-ID: <20261216145306.522818498@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Petr Kracík <petrkr@petrkr.net>

commit 9479d2eba502d4fe3d895a155bde5cec2ee783fb upstream.

Like the CH343, the CH9102 (1a86:55d4) does not advertise
CAP_BRK. Apply the existing MISSING_CAP_BRK quirk to restore
communication with DS2480B 1-Wire adapters.

Tested successfully with DigiTemp and OWServer on Linux 6.12.117.

Fixes: 66aad7d8d3ec5 ("usb: cdc-acm: return correct error code on unsupported break")
Cc: stable@kernel.org
Signed-off-by: Petr Kracík <petrkr@petrkr.net>
Link: https://patch.msgid.link/20261202-fix-ch9102-break-v1-1-ff254915e57d@petrkr.net
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/class/cdc-acm.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/drivers/usb/class/cdc-acm.c
+++ b/drivers/usb/class/cdc-acm.c
@@ -2078,8 +2078,9 @@ static const struct usb_device_id acm_id
 	.driver_info = IGNORE_DEVICE,
 	},
 
-	/* CH343 supports CAP_BRK, but doesn't advertise it */
+	/* CH343 and CH9102 support CAP_BRK, but don't advertise it */
 	{ USB_DEVICE(0x1a86, 0x55d3), .driver_info = MISSING_CAP_BRK, },
+	{ USB_DEVICE(0x1a86, 0x55d4), .driver_info = MISSING_CAP_BRK, },
 	/* CH347F likewise; not its vendor interface */
 	{ USB_DEVICE_INTERFACE_CLASS(0x1a86, 0x55de, USB_CLASS_COMM),
 	  .driver_info = MISSING_CAP_BRK, },


