Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291519;
	b=mVZdyV1hqU5WBqLJQQqXh/M0NKcFlINr4m+AIcPuU+oxJ/snxya3H64MVO9fpV/HpAe9
	 /8/nvJvH7F/hNBkhsO5wcI1ijLVNDjQrAgxXScozocvbyEiu9QRslbziUNEqv+BQzmJ29
	 cO4gJglRcTZFcJ/xnTYXDUp2ltkuHpY3Ku6ea5EiQAa8os3Z0Z3V5IMK/b2YpOy7km+GQ
	 MCqV9+laJJc4qCfOGBmuN6c1NZtcJMk2mMske2uSqsJ+xO1X+XWYX8BhjrmkCXJm8eTOU
	 CgVE7i0/cKt8jkWtRqnSwt4gYVDTiX+I5tZxrxTb3KL3LASKx4NqXpUVm3B5uSTVfhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291519;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=qFpC5EvRj7Om8t8xlst0jamUkcKIsVqDvs52oLvxV7o=;
	b=B7WOLXdHkwAzMgAuMjrqF8YNZp0/pmciTm/kTpIF2nQ47icvOkSQ7iYTIM2wgNG1QxP+
	 xiL3/x5sjgsEs0uuLjazS9tF3WyX0Dg+HeOFHd3v4K9NBr3bAvegZg4mMQomk4pkkU7eS
	 7fhHX+fcu8zCg2+RtIxl8IaIP4ElVvgUyy/FcnfUduzrjLY0YCtVtyvlBJfSoUPQiOxPd
	 vjHnaQArT+m6rwhJr6cPuP++z+17whDrO7xdZ5iBSf1MP084sAcz56QrEd6LoY94BCOt8
	 AOPZ7p97hPtmJeZuZf+S09X65t9oiYeOR+jzvAYyIcZl9cKKvmd1zdcm9JPY8XytAfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hBZKKn6Q;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04E6D606A324;
	Mon, 14 Dec 2026 23:38:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04E6D606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hBZKKn6Q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797291518; x=1828827518;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=qFpC5EvRj7Om8t8xlst0jamUkcKIsVqDvs52oLvxV7o=;
  b=hBZKKn6QB65vJFX1zjsqEEGTCFlHt4qDYsLZQF5ads6LsdaYeqbvpwen
   yDBLvGprE+JPImXmS49KyXQNOkq0MPCtxnOyJsXbNDW0f104xnW94P3i6
   nFbRiPVXRQzAGE/uPVtjeq0XstvjLKNBHd3F2JkVATD28W2NU5+rIEglf
   xlYVHFQwVzuocZhvHWAPHQ7NWJRwh1M8e9QcEPPkCcrOVvkERiZYcOgP2
   2rlKp6bXOH8MxEGOXQkoB8PxGmGhb1Op0BNi/P8cDELnc8gic6q3H5JlA
   5wnCcWtx1JlzJ1i6QAiuMdrJtMgqdiPh/0WIB2Id+6NmxUgl/nlMRatfs
   Q==;
X-CSE-ConnectionGUID: wo6PqShqTRCJO2ghdB6m4A==
X-CSE-MsgGUID: vbDgN6/2RP+M4vITQMQUWQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6270775"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6270775"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 15:38:37 -0800
X-CSE-ConnectionGUID: /nzN0tvAROSaP+0C5CoLGQ==
X-CSE-MsgGUID: BS98/L2FTzCoarGvyUB/tA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="16890232"
Received: from abityuts-desk1.ger.corp.intel.com (HELO [10.245.244.48]) ([10.245.244.48])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 15:38:35 -0800
Message-ID: <c77b31c9-3a86-4a18-8619-2b45451b3f92@linux.intel.com>
Date: Tue, 15 Dec 2026 01:38:32 +0200
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [REGRESSION] v7.3.8: xhci: Xbox-mode switch of GameSir/Zikway,
 2.4G dongle fails with -19, falls back to HID mode
To: Yiyu Zhou <yiyu@yiyuzhou.io>, Saad Ahmed <saadahmedcronos@gmail.com>
Cc: Michal Pecio <michal.pecio@gmail.com>,
 Greg KH <gregkh@linuxfoundation.org>, Sasha Levin <sashal@kernel.org>,
 Dennis Wissel <dennis@dsine.de>, stable@vger.kernel.org,
 patches@lists.linux.dev, linux-usb@vger.kernel.org,
 regressions@lists.linux.dev, Alan Stern <stern@rowland.harvard.edu>
References: <20261204100636.290515864@linuxfoundation.org>
 <394c5518-a492-4bcb-8ddd-3918505873c3@gmail.com>
 <20261213045223.2750860-1-yiyu@yiyuzhou.io>
 <0220a556-d06e-4022-b16b-b0886a1a0973@gmail.com>
 <20261213211800.2689178-1-yiyu@yiyuzhou.io>
Content-Language: en-US
From: Mathias Nyman <mathias.nyman@linux.intel.com>
In-Reply-To: <20261213211800.2689178-1-yiyu@yiyuzhou.io>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/13/26 23:18, Yiyu Zhou wrote:
> On Sun, 13 Dec 2026 15:44:18 +0500, Saad Ahmed wrote:
>> I am attaching the logs which are unedited except for my hostname
>> and MAC address which I masked. There's dmesg, trace and lsusb
>> for each kernel I tested on.
> 
> Hi Saad,
> 
> Thanks, the traces answer the question from my last mail.  The dongle
> really does drop off the bus, on every kernel you tested.  From
> trace-7.3.8-arch1-1.txt, summarized:
> 
>    66.150179  GET_DESCRIPTOR(DEVICE_QUALIFIER, 10) queued
>    66.151886  Stall Error
>    66.151986  same request queued again by usb_get_descriptor()
>    66.153747  port 3-2: 0x000202a0 Speed=0 Link=RxDetect PP CSC
>    66.155875  USB Transaction Error on the retry
> 
> The port reports CCS=0 1.9 ms after the STALL, so the -19 from
> 6895dbdc19d9 is for a device that is really gone.  The traces from
> 7.3.7, the revert build and 6.18.67 show the same drop, 1.8 to 1.9 ms
> after the same STALL.
> 
> What differs between the runs is what the host does next.  The time
> below is from the drop to the next "new full-speed USB device":
> 
>                    config read   next
>                    before drop   enumeration   comes back as
>    7.3.7           no            10.6 s        045e:028e, xpad
>    7.3.8 + revert  no            10.8 s        045e:028e, xpad
>    7.3.8           no            0.58 s        3537:1041, HID
>    6.18.67         no            0.59 s        3537:1041, HID
>    7.3.8 + :i      yes           0.47 s        045e:028e, xpad
> 
> On 7.3.7 and the revert build, the qualifier retry and then the
> configuration read each waited for the 5 s timeout before the port was
> reset, and the dongle stayed in XInput mode.  That wait is the hang
> 6895dbdc19d9 removed.  6.18.67 fails the same way as 7.3.8, so 7.3.7
> working looks like a side effect of that hang.
> 
> In my last mail I guessed that the qualifier request might be what
> sets this off.  It isn't: with :i there is no STALL, and the dongle
> still drops, 1.6 ms after the configuration read completes, during the
> string descriptor read that follows.  Skipping the qualifier read only
> moves the configuration read ahead of the drop.  Before the drop the
> dongle reports a 153-byte configuration; after it re-attaches, it
> reports 105 bytes in XInput mode (matching your lsusb -v) and 98 bytes
> in HID mode.
> 
> Reverting would bring back the hang 6895dbdc19d9 fixed, so I'd rather
> add 045e:028e to usb_quirk_list with USB_QUIRK_DEVICE_QUALIFIER, the
> quirk you tested.  045e:028e is the Xbox 360 controller ID that many
> third-party pads reuse, but the quirk only makes check_highspeed()
> return early, so those pads would only lose the "not running at top
> speed" message.  The margin is thin, though: with :i the configuration
> read finished 1.6 ms before the drop, so it may not hold on every
> host.
> 
> Michal, Mathias, would you take that quirk, or would you rather handle
> a device that drops off mid-enumeration some other way?  If the quirk
> is fine, I'll send a patch.

I don't think the quirk is the right solution.

Seems that kernel v7.3.7, and 7.3.8+quirk only work based on luck, relying
on usb core failing slow enough during enumeration so that the disconnected
device has time to reconnect and debounce before next port init retry resets
the device.

I think USB2 devices need something around 100ms debounce before first reset.

USB core doesn't really notice the disconnect mid enumeration.
In kernel v7.3.7 the device had time to debounce until get descriptor URBs
timed out. (5-10 sec)  before core (re-)reset the port.
By then the port was already in 0x206e1 (connected, polling, Full-speed,
  Connect status change) state

In v7.3.8 usb core immediately disables and resets the port as submit_urb()
returns -ENODEV if link is down. So we try to reset a non-existing port
3ms after disconnect.

Port disconnect evet:
   66.153747: xhci_handle_port_status: port 3-2: 0x000202a0 Speed=0 Link=RxDetect PP CSC
Port disable (2ms after disconnect, write PED bit)
   66.155987: xhci_portsc_writel: port 3-2: 0x000002a2 Speed=0 Link=RxDetect PP PED
Port reset ( less than 1ms since port disable, 3ms since disconnect. write PR bit)
   66.156103: xhci_portsc_writel: port 3-2: 0x000002b0 Speed=0 Link=RxDetect PP PR

Notice port  is still in RxDetect while we try to reset it.

I asked Claude for suggestions to fix it, and result looks like something
worth trying:

diff --git a/drivers/usb/core/hub.c b/drivers/usb/core/hub.c
index a435912c2c60..042b09019a00 100644
--- a/drivers/usb/core/hub.c
+++ b/drivers/usb/core/hub.c
@@ -5617,6 +5617,23 @@ static void hub_port_connect(struct usb_hub *hub, int port1, u16 portstatus,
  		if ((status == -ENOTCONN) || (status == -ENOTSUPP))
  			break;
  
+		/*
+		 * Device disconnected, or disconnected and reconnected, during
+		 * enumeration. Don't retry immediately, a retry would reset the
+		 * port right when a device reconnects, without the connect
+		 * debounce. Leave the connect change pending, and let
+		 * port_event() handle it as a new connection.
+		 */
+		if (!usb_hub_port_status(hub, port1, &portstatus, &portchange) &&
+		    ((portchange & USB_PORT_STAT_C_CONNECTION) ||
+		     !(portstatus & USB_PORT_STAT_CONNECTION))) {
+			dev_dbg(&port_dev->dev,
+				"connection changed during enumeration, status %d\n",
+				status);
+			status = -ENOTCONN;
+			break;
+		}
+
  		/* When halfway through our retry count, power-cycle the port */
  		if (i == (PORT_INIT_TRIES - 1) / 2) {
  			int prr_reset;

Thanks
Mathias
