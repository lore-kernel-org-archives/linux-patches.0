Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445258;
	b=IhGOosAY8KzRrAk4knx0AiCeEeqFNkE1ypoQmvAf5s1V3obH4t1HMei19nciToeJW5S3
	 K7DfSTiWjwB2go/ryO8S54xDxlRpEJ8/Oiu7J1kizGxRCYRJb/Rj6BonmxcvK6rlIbv/t
	 cZyYsoejl8x/29sJHEDnun1TLcBQ/NaO7GYkOBGCiWCfuYW882jhsfcb4QCxPaZiByqIf
	 EXrJLvpzQAFfhOw4HNm6tBbPL3rP2HOjLSOy6fVU9h46MT5i7knEmmRgakdIuXAtauCmv
	 Pywnzl2fVx2Ppx3FxVi+gaoUn6GFdy1WIAnISXFTmOyEz4XiHwL9kjCeDAyEr09eh0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445258;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HyVS225zs6HrWCe+AE3BQZjdjpGB9G3JKqKbzVsjpgc=;
	b=LBVlwxjYZ5BEiW5XRuIhm9vjZmDnYktwr45XFQjW9FbTtzLqhNbOW8QLZVH9J+Rdk788
	 PRG3RjXQMoNYrsoU0xiQkG2F8K994KyuLLy3MrZdmFba4bBPoZPkg5RuwmI5qVAeC9zVz
	 stQQcEhQcuhDrb+Gqvlpa0SjyfOwLmnclYyZ2bC3IJjZTMIF5nCzP8WinGHg3YunOuvgh
	 s57toLr6OUqji7Y3ZGcnWJoDiMSVV5equX+N3zK66EENZ6I6996PnwxSbBqquS/4UNnrI
	 +X8W/J+PiFoL3HcfoTpMyFWng1zr8pg1vdnKaAHF6Y8f6mrcjKuVT3UufVxEP8F9E9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="A/Uo0k6/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D2C4606A31D;
	Wed, 16 Dec 2026 18:20:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=A/Uo0k6/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2B3F1F00936;
	Wed, 16 Dec 2026 18:20:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445258;
	bh=HyVS225zs6HrWCe+AE3BQZjdjpGB9G3JKqKbzVsjpgc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=A/Uo0k6/wkHNuoo3pYSvCxaSOSBer3iuD6XQVm8ygz8W3jS6NRmvMAotI8rESPRCW
	 TWR6uGnz8QFKmHukyvCXSDBW++hWxXbrUrUC4cCdqFCs/y+s8olgTnA6F3HuE2wCzd
	 axUkYwIteu4bjBBuMGhlTyDUR2JGc2tC9S7OOuT0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Thomas Touhey <thomas@touhey.fr>,
	Artem Novak <artem122novak@gmail.com>
Subject: [PATCH 6.1 395/540] usb: storage: add quirks for CASIO calculators
Date: Wed, 16 Dec 2026 15:50:52 +0100
Message-ID: <20261216145257.206025528@linuxfoundation.org>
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


