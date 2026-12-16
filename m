Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443713;
	b=GagmB4+ns4L1ekq5sWLxNkyp0lmAs14Z2+nRBGU+xLXaCjK5ohAQa3X2/jmC7tI8AaAf
	 tL8K3EFhM+6NHxynRbZbrkkcuzEYA2EHXCCSFAW8vAtxQymVj/3sy0+t6LRp1kI2bHQfi
	 NPC8OPtQfv214evOqCjTCH9Vp4xOlTk0Rd99dYiTMuIhYsw1Sh3DB1qCiEju51BNr62P4
	 Qad+S0HNbLPs8+3EjzEKj9sOynW59724XYUP18++8KGUR/ntPB3m+Z1PimYJSjoEoKRf1
	 AOkYvpJp6ql2QsrlBrXkAzvyhpN+rEMfeZD+YrhceAmS0UbdgqOPzMy5ChGLEFzCmVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443713;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qSCxLp9koYs2JGx+34nDfNUIgT91BbwNnCGguzrk0MM=;
	b=KrWmJpimV24/nBEsAfQOx+yRCEVj9jW8gQ824DxC2ildJLRWKDU07iS7FvmXjPY4JG3C
	 o8zzMTs7OFPHL3ThPtmCzpBC7hS2Wxz7xZ0rbOOVLt1ZgwLQGy4F7TfcencMba5Pj2ljk
	 tAEbcQ8fZn/hFr/Cb5Xozdwj52UMAVZPVnl0VOJnmW8s2K1RxqicC2K6o4+QuxK39ZZ9P
	 HphebI6c/FHANpB28PdEOVo2Xok80kOXmXZQOFQ6/W0llYmjThLkp2PLHtuYGcnn/J4T4
	 eyQF9VUh1X93xZY3ZY364KxGQc03YPJv/p2cjxxeXRR8+bMFRu86ge5dlaIMUt3+rvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BRfiS0RQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54D95606A322;
	Wed, 16 Dec 2026 17:55:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BRfiS0RQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ABD321F01562;
	Wed, 16 Dec 2026 17:55:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443713;
	bh=qSCxLp9koYs2JGx+34nDfNUIgT91BbwNnCGguzrk0MM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BRfiS0RQiL+oQsinTh+t5RWlSi90UyfQgr6jgBFedh+Z5tgt8fj5A+HWHIvV3S4du
	 qbgmlPBlceWLStBw47rX6mHSVu8nDiSkYiPLdSN+16DZPb+++u9gXpcWUnR5gw4Gz3
	 F3ZtwmvAN3BrezJuFNhiS/IMiWKFR0Fp/HZeUh3A=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Thomas Touhey <thomas@touhey.fr>,
	Artem Novak <artem122novak@gmail.com>
Subject: [PATCH 6.6 447/631] usb: storage: add quirks for CASIO calculators
Date: Wed, 16 Dec 2026 15:50:23 +0100
Message-ID: <20261216145305.928045562@linuxfoundation.org>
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

From: Thomas Touhey <thomas@touhey.fr>

commit 04aed9e674be821274b78d8a9c42ecba8ddd9471 upstream.

CASIO calculators using USB Mass Storage, bearing
product IDs 6102 and 6103, always report non-zero
dCSWDataResidue for requested transfer length
>4096 bytes while bCSWStatus == 0.

Information about an fx-CG50 (OS 3.11):
T:  Bus=03 Lev=01 Prnt=01 Port=06 Cnt=03 Dev#= 24 Spd=480  MxCh= 0
D:  Ver= 2.00 Cls=00(>ifc ) Sub=00 Prot=00 MxPS=64 #Cfgs=  1
P:  Vendor=07cf ProdID=6102 Rev= 1.00
S:  Manufacturer=CASIO MassStorage Device
S:  Product=CASIO MassStorage Device
S:  SerialNumber=0000xdPUBVUq
C:* #Ifs= 1 Cfg#= 1 Atr=c0 MxPwr=100mA
I:* If#= 0 Alt= 0 #EPs= 2 Cls=08(stor.) Sub=06 Prot=50 Driver=usb-storage
E:  Ad=01(O) Atr=02(Bulk) MxPS= 512 Ivl=0ms
E:  Ad=82(I) Atr=02(Bulk) MxPS= 512 Ivl=0ms

Information about an fx-9750GIII (OS 3.71):
T:  Bus=03 Lev=01 Prnt=01 Port=06 Cnt=03 Dev#= 25 Spd=480  MxCh= 0
D:  Ver= 2.00 Cls=00(>ifc ) Sub=00 Prot=00 MxPS=64 #Cfgs=  1
P:  Vendor=07cf ProdID=6103 Rev= 1.00
S:  Manufacturer=CASIO MassStorage Device
S:  Product=CASIO MassStorage Device
S:  SerialNumber=000000000001
C:* #Ifs= 1 Cfg#= 1 Atr=c0 MxPwr=100mA
I:* If#= 0 Alt= 0 #EPs= 2 Cls=08(stor.) Sub=06 Prot=50 Driver=usb-storage
E:  Ad=01(O) Atr=02(Bulk) MxPS= 512 Ivl=0ms
E:  Ad=82(I) Atr=02(Bulk) MxPS= 512 Ivl=0ms

Cc: stable <stable@kernel.org>
Signed-off-by: Thomas Touhey <thomas@touhey.fr>
Tested-by: Artem Novak <artem122novak@gmail.com>
Link: https://patch.msgid.link/20261105151348.19009-1-thomas@touhey.fr
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/storage/unusual_devs.h |   19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

--- a/drivers/usb/storage/unusual_devs.h
+++ b/drivers/usb/storage/unusual_devs.h
@@ -1168,6 +1168,25 @@ UNUSUAL_DEV( 0x07cf, 0x1167, 0x0100, 0x0
 		"EX-N1 DigitalCamera",
 		USB_SC_8070, USB_PR_DEVICE, NULL, 0),
 
+/*
+ * CASIO calculators using UMS for "USB Key" mode always
+ * reports non-zero residue when the transfer length is larger
+ * than 4096 bytes.
+ *
+ * Reported by Thomas Touhey <thomas@touhey.fr>
+ * and augmented by 0v0katai <0v0katai@gmail.com>
+ */
+UNUSUAL_DEV( 0x07cf, 0x6102, 0x0100, 0x0100,
+	     "Casio",
+	     "fx-CP400",
+	     USB_SC_DEVICE, USB_PR_DEVICE, NULL,
+	     US_FL_IGNORE_RESIDUE ),
+UNUSUAL_DEV( 0x07cf, 0x6103, 0x0100, 0x0100,
+	     "Casio",
+	     "fx-CG50",
+	     USB_SC_DEVICE, USB_PR_DEVICE, NULL,
+	     US_FL_IGNORE_RESIDUE ),
+
 /* Submitted by Hartmut Wahl <hwahl@hwahl.de>*/
 UNUSUAL_DEV( 0x0839, 0x000a, 0x0001, 0x0001,
 		"Samsung",


