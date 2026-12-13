Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797137562;
	b=DcZEIh9yPNj6zR4LUFId4pZDGmss3HjsGCoX4+1zUaUvOsG7U0J7PGm0xg6zGdFfJKJQ
	 LvQc+YcmA0GgZtwkCDiahCFCuKGfB5aCR7lFJZoL6GjcgeRdrMyTCgcV/aP+jmzLskYLG
	 pFwfAZ+kd93ODnJdMkqErS24gYb1knoqj+Rl+OTDY/VOA2cOStc6KFoNQnG8doAjCS2Ne
	 uWDIYv3VcWDOAmETDHedAFeOJ0MbiIIeZxsYOm8sw+E+/HumIoj01CzXr3/osVVoYZ6Ft
	 EgfcbsulFAnHdwJ1Zof7PS6MRFktVLeFurKU/TKLQaaYfrkBMt2gwITDkg9QXQV8Vbw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797137562;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-ZohoMailClient;
	bh=6YkHdpxR7wdpSWAWtwjnOWV0YuFuxvrLrucpmjy6RHA=;
	b=sBE9mC9+jWwKauqj48zULIkGLjVEGKerNuWg7CwRV3D8MnIe1AsuOLEM7f/qy5watgu5
	 FFMeQkQEW5PmvjDJH38EpWzF9lMw/uP5N3LN51GZHMYqw/YwYk0asT1FZCSCIrOuNUCWv
	 SXrYRd4TnFh4zRKXi04JVxMdIwAJPryBiI0byYihjAQnvTaLibDZUolVvA6k8y4i0AACT
	 gFiW0N1QZ3qSeuDGIYEmZfwNqWi1q3Jrso6fSQGq1vWrhhqCOnzbqcBes9rxxFQYClVe4
	 i8B2lktCtF/1J8gEqAIajQ6hztscIlp9YlrhnUnAR+FuR5f7b2KXw1p8hdhlBGGRjvA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=yiyuzhou.io;
	spf=pass smtp.mailfrom=yiyuzhou.io;
	dkim=pass header.d=yiyuzhou.io header.i=@yiyuzhou.io header.a=rsa-sha256 header.s=zmail header.b=Hx9EobnE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.15
Received: from sender5-op-o15.zoho.com (sender5-op-o15.zoho.com [165.173.182.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15BEB606A31D;
	Sun, 13 Dec 2026 04:52:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15BEB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=yiyuzhou.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yiyuzhou.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=yiyuzhou.io header.i=@yiyuzhou.io header.a=rsa-sha256 header.s=zmail header.b=Hx9EobnE
ARC-Seal: i=1; a=rsa-sha256; t=1797137548; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=LdYqzymA6nrOiS5E+Nxqe6Lb9p+CRIgdt2jPCXLgjyZ3YXm6AfkkS7tjavw8t/wsXCvrVYF4/GrAI8iH8YY5U7eAfWS2EgVxyJTUus+gM5y/Tjh6tT5WetWWZovXFqVAGRfh8evJBDnnbf79eUsb4v9UniEu+VCYbwCcH/xP2bY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797137548; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=6YkHdpxR7wdpSWAWtwjnOWV0YuFuxvrLrucpmjy6RHA=; 
	b=QlbfW2OaslyT1wmNnRB4WtpISriqoPsEVXTifNehD0q6fVpEhRatukRZX9Wue4N1akph+a733nTPDEBUZMPli87gg6vpt96bwx0QFoMZ+eF1YTwwxdBGHsG5SQuvzwEEMG5eD886w/trFiQ3qZ5bscbO9kgLr7y+ZvkpJqbyGtQ=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=yiyuzhou.io;
	spf=pass  smtp.mailfrom=yiyu@yiyuzhou.io;
	dmarc=pass header.from=<yiyu@yiyuzhou.io>
DKIM-Signature: a=rsa-sha256; b=Hx9EobnEWlvieEs7b8C/8lHXa8jLyaGQjihRM9D+EO+l9ZPTmQhsVlduLbXLE4JDCGL63HoQBQS9US58BphDhwalPn4E+OkA0kB2p/fthc1XM4kqgPd5AshHh6xjmHAokhB2bIXkCB80G9TE4KD5YsGLU1uvkSh1ymlJoEMmOzA=; c=relaxed/relaxed; s=zmail; d=yiyuzhou.io; v=1; bh=6YkHdpxR7wdpSWAWtwjnOWV0YuFuxvrLrucpmjy6RHA=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797137544789704.3078817551079;
	Sat, 12 Dec 2026 20:52:24 -0800 (PST)
From: Yiyu Zhou <yiyu@yiyuzhou.io>
To: Saad Ahmed <saadahmedcronos@gmail.com>
Cc: Michal Pecio <michal.pecio@gmail.com>,
	Mathias Nyman <mathias.nyman@linux.intel.com>,
	Greg KH <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>,
	Dennis Wissel <dennis@dsine.de>,
	stable@vger.kernel.org,
	patches@lists.linux.dev,
	linux-usb@vger.kernel.org,
	regressions@lists.linux.dev
Subject: Re: [REGRESSION] v7.3.8: xhci: Xbox-mode switch of GameSir/Zikway, 2.4G dongle fails with -19, falls back to HID mode
Date: Sat, 12 Dec 2026 20:52:23 -0800
Message-ID: <20261213045223.2750860-1-yiyu@yiyuzhou.io>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <394c5518-a492-4bcb-8ddd-3918505873c3@gmail.com>
References: <20261204100636.290515864@linuxfoundation.org> <394c5518-a492-4bcb-8ddd-3918505873c3@gmail.com>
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
X-ZohoMailClient: External

On Sat, 12 Dec 2026 19:11:24 +0500, Saad Ahmed wrote:
> With dynamic debug enabled for drivers/usb/host/xhci.c, the new check
> in xhci_urb_enqueue() fires on the 045e:028e device immediately before
> the -19 (7.3.8, AMD 600 series chipset controller):
>
>    18:38:39.513957 xhci-pci-prom21 0000:0e:00.0: Resetting device with slot ID 6
>    18:38:39.514226 xhci-pci-prom21 0000:0e:00.0: Can't reset device (slot ID 6) in default state
>    18:38:39.514328 xhci-pci-prom21 0000:0e:00.0: Not freeing device rings.
>    18:38:39.610742 xhci-pci-prom21 0000:0e:00.0: Can't queue urb, port disconnect or link inactive
>    18:38:39.611045 usb 6-4: New USB device found, idVendor=045e, idProduct=028e, bcdDevice= 1.10
>    18:38:39.611089 xhci-pci-prom21 0000:0e:00.0: Can't queue urb, port disconnect or link inactive
>    18:38:39.611204 xhci-pci-prom21 0000:0e:00.0: Can't queue urb, port disconnect or link inactive
>    18:38:39.611311 xhci-pci-prom21 0000:0e:00.0: Can't queue urb, port disconnect or link inactive
>    18:38:39.611415 usb 6-4: unable to read config index 0 descriptor/start: -19

Hi Saad,

Thanks for the report.  6895dbdc19d9 is my patch, so I'd like to track
this down.

That message comes from the check 6895dbdc19d9 added to
xhci_urb_enqueue().  ep0 gets EP_DROP_PENDING when it halts while xhci
thinks the port is disconnected, and new URBs are refused until the
device is reset.  7.3.7 set the same flag in the same case, but left
the URB waiting instead of failing it, which would match the 5 s -110
you see there.

The first refused URB is logged before "New USB device found", so ep0
was already blocked before usb_new_device().  For this device that
request is most likely the device qualifier read from
check_highspeed(), which a full-speed device normally STALLs.  What I
can't tell yet is whether the dongle really dropped off the bus at
that point, or whether ep0 got a normal STALL while xhci still had the
port marked as disconnected.  The lines that would show this (port
change events with PORTSC, the transfer completion code, and "Reset
and clean up ep0 slot 6 after disconnect") come from xhci-ring.c, so
they are not logged when dynamic debug is only enabled for xhci.c.

Could you send the following?

1. The revert test Michal asked for.  In 7.3.y both commits need to
   go, the follow-up first:

     git revert 66d22556db97 9101e54f1b5c

   With both reverted, the xhci code matches 7.3.7 except for comment
   fixes.

2. Complete, unedited logs from 7.3.8 and 7.3.7, using the same USB
   port on both.  Unplug the dongle, then as root:

     echo 'module xhci_hcd +p' > /proc/dynamic_debug/control
     echo 'module usbcore +p' > /proc/dynamic_debug/control
     echo 16384 > /sys/kernel/tracing/buffer_size_kb
     echo > /sys/kernel/tracing/trace
     echo 1 > /sys/kernel/tracing/events/xhci-hcd/enable

   Plug the dongle in, wait about 15 seconds, then:

     echo 0 > /sys/kernel/tracing/events/xhci-hcd/enable
     dmesg > dmesg-$(uname -r).txt
     cat /sys/kernel/tracing/trace > trace-$(uname -r).txt

   Please send the whole files rather than excerpts, compressed if they
   are too big for the list.  On 7.3.7, the output of
   "lsusb -v -d 045e:028e" while the dongle is in XInput mode would
   also help.

3. A boot of 7.3.8 with usbcore.quirks=045e:028e:i instead of the :g
   quirk.  This skips the device qualifier request.  If the dongle then
   stays in XInput mode and xpad binds, that request is what sets this
   off, and you have a workaround until it is fixed.

4. If it is easy for you, a kernel older than 7.3, for example 6.18.y
   LTS.  That would show whether the first XInput enumeration also
   fails without the v7.3 commits listed in the Fixes: tags of
   6895dbdc19d9.

Thanks,
Yiyu
