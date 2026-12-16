Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439196;
	b=Ao+ECWk+K+rWiobPyvQRoD/6UMAOQ7H/XFC2VrIW94roX2k8RvDcjL9qEG5Ef5V29pTN
	 hD9trxDFUj/P5AjFAGtXZwYPCl5VG2izB7pPXhtwhPo35elxF7/v1BHjQ1Yf2XDYTyWSa
	 8L0H8CtvruD80BjJSHuA3JwXQyMIIS2w25PSZSo4bzteS+zN7OOkvwSXQMf+JRn8L+c/7
	 thB6X738MDObKlirRavvE/3nxlJOtLby8veXj1uWsfQALEvOGtS2PuZedFog1MDEOazY7
	 NIy+VclwkyRJ6+H5ccb2KkrjlL9VBU3m4xqJVWDP5f/Y3ZLDcN2t3M4nE/0BdRldDdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439196;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LhkjGQSga7VLZ2PFQCr6l25OGeskODORKQVWGWuNdE4=;
	b=4pLk/68x7kHwp91t2A0o+Ondh1Zy0BuI9o6AFLh4YTsJQXJelveMFSN7mfjhcGSeNNwE
	 kLHHx4jf3DuPhGVU7jpFGlkZuxqDcAyvoIj3LBGB4kdMw4SwoP3yOTU8tGO2KDNRASSCA
	 15Narjs//AVOrkZJVLF0ac7T1j2Lmbrsjla4NfnNyqdPZc+eTfIFMwEgom6hv/+uHVq2j
	 YoQUsNVdBiZKwMzrBX3qa8ZQOcZ+gMgFv+mWC3lxhgsuJ4c+6Aeo+VAUqNvVNGZdsXlcK
	 ln7aV6eydSGjEIq9UjWPYZGbSixNA+9e3Pobdlwd6GPSIKl2XPOmsjRruII1h4xdngA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=00Ezokhl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1A80606A31D;
	Wed, 16 Dec 2026 16:39:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=00Ezokhl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E2081F00936;
	Wed, 16 Dec 2026 16:39:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439196;
	bh=LhkjGQSga7VLZ2PFQCr6l25OGeskODORKQVWGWuNdE4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=00Ezokhls/bPr5KilRYijoqnwqMrUDUKFMhL9zCbns4NngEI7h9I76UeBhqJnXWso
	 VPR/OX4+17oOHPRPg0+iP8MGVIemYQqk9JLq9igP/tqVeemkkgJrPXy+w0PiYcP+SR
	 L4ffCxrA1b+dEsCHjE4QBQiEh4/UswxgaXEWHDvw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable@kernel.org,
	Bram van den Heuvel <bram@vandenheuvel.online>,
	Alan Stern <stern@rowland.harvard.edu>
Subject: [PATCH 6.18 594/986] USB: quirks: add NO_LPM for Kingston DataTraveler Duo
Date: Wed, 16 Dec 2026 15:47:33 +0100
Message-ID: <20261216145343.144807963@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

From: Bram van den Heuvel <bram@vandenheuvel.online>

commit 273ff735fa91261ad3229552dfb3b9578234ca64 upstream.

The Kingston DataTraveler Duo (0951:173c) repeatedly disconnects and
reconnects when attached to a SuperSpeed root-hub port with USB 3 Link
Power Management enabled. The kernel logs only a plain "USB disconnect",
with no I/O errors or resets, and the drive re-enumerates about 0.25 s
later. On a Framework 13 (Tiger Lake TCSS xHCI, 8086:9a13) running
7.2.11, one drive re-enumerated 72 times in about 5.5 minutes. The same
drive also disconnects repeatedly on a Dell XPS from around 2016 with
older kernels, so the problem is not tied to one host controller.
Several drives of this model show the same behaviour.

The disconnects happen about 0.45 s after the host sends a command to
an idle drive, such as the first INQUIRY after enumeration or the
periodic media-change poll. Sustained reads are unaffected. This points
to the drive failing to exit U1/U2.

Disabling LPM with usbcore.quirks=0951:173c:k stops the disconnects
completely, including during a 497 MB read and accesses after idle
periods.

Another owner of this drive reported the same problem in 2021
(linked below).

The Kingston DataTraveler 3.0 (0951:1666) had the same symptom and
already has this quirk, added in commit afaa2e745a24 ("USB: Add NO_LPM
quirk for Kingston flash drive") after bugzilla #208257.

Link: https://community.frame.work/t/device-incompatibility-kingston-datatraveler-duo/11477
Closes: https://bugzilla.kernel.org/show_bug.cgi?id=222222
Cc: stable@kernel.org
Signed-off-by: Bram van den Heuvel <bram@vandenheuvel.online>
Acked-by: Alan Stern <stern@rowland.harvard.edu>
Link: https://patch.msgid.link/20261101172944.59384-1-bram@vandenheuvel.online
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/core/quirks.c |    3 +++
 1 file changed, 3 insertions(+)

--- a/drivers/usb/core/quirks.c
+++ b/drivers/usb/core/quirks.c
@@ -427,6 +427,9 @@ static const struct usb_device_id usb_qu
 	{ USB_DEVICE(0x0951, 0x1666), .driver_info = USB_QUIRK_NO_LPM |
 			USB_QUIRK_DELAY_INIT },
 
+	/* Kingston DataTraveler Duo */
+	{ USB_DEVICE(0x0951, 0x173c), .driver_info = USB_QUIRK_NO_LPM },
+
 	/* TOSHIBA TransMemory-Mx */
 	{ USB_DEVICE(0x0930, 0x1408), .driver_info = USB_QUIRK_NO_LPM },
 


