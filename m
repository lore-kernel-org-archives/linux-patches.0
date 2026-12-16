Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797458071;
	b=HrBwPyERHnUXJbRX9UXYZgFyEZZl0fPqLEDnTAp760ysN848Tohbb1AFTaRWs3zDtYH5
	 DVFAeYbdWCb5AD/rIiWvN19Vv2nlwpC9xsUnxCC+SJztEriqEvIQ7St20diLKlVq06uX2
	 hNIK0w52e2tVNrou7JK63AgixskT3I+a80F3CfxDB7xhaDAD/nkiZXCoKzzpLmQMmPCDl
	 HSHu7vXvlJa1KzbOLGh77LkJXjrfyPiPrMPRaJ5oioVwMnpWoKfd1w265slNrx7QrPsGi
	 vsc3roy6aD3mrZRZlHGhJeHgmFPkiyoMxjOAnkLu3jHniTQ6lQGRv+43Mk08+OXopMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797458071;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=UExYERwn+9UGSvjk0WSY5et/lC+ttWQ/8urtUPMXIlA=;
	b=WVUHqQdVYxOEom9FG1nIoTfpHzhhwOPZfuBCNAQZtQS7E17sRjv9EDjPehFXPA7rztZG
	 YQg36/+Tw5/CzJ135wWfKljMgB09xMrm4Y2ip7c4y8fTMkKe9e8GGokd5TTamyo9wZJWY
	 2QdgmOqHXgnoO4KGhAgw73aO1cx7+t18shq8pUM/RCdhPRKi6A72RhpzPeCzIcT0/0QLT
	 4LoO6pfMGJpXjbJ6fVohYZodP4L+z4gMBLBDih1VRQhnUq/tw0l8rXMtLlF2o4zGGPzNp
	 131gt1LmCzYQUQsfhlDxUYYnerCpo9vzWhTa6hej7z79YeVp5Qrw7dFNsNMn6QVzPLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JUyLEsPa;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C80BB606A320;
	Wed, 16 Dec 2026 21:54:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C80BB606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JUyLEsPa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797458070; x=1828994070;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=UExYERwn+9UGSvjk0WSY5et/lC+ttWQ/8urtUPMXIlA=;
  b=JUyLEsPaD5CizbLIGeXu7JuWJXSAof9+YhPGo3Gs3ihrnSvIVOBX8n3b
   pY6NKMYgQpJ/qlAg2wIMXNTqx7O214hVXDyLskcm8B06nPCYWAqYqYtnG
   +AEsry3LfUXTPsjYrUDeUtFLa5W43Pvk/nk9ecgX2QhDEk4vgl6+2toKV
   AizQRsngHd3v6/uz3jTD4pj8h0rh/ydvcjM1GKyozZiwxXvRDIqjk/Y8A
   8zUU/zOMXvcdscdlRuSOmDeackFYKoR3fAVqIHYlbH/Hp4Gg9BL+6x4jU
   2GtEu5Er1i3qHbTCsyrD9bHaEw9M25J6cF0mYsdfDrxSqJnbiqZqjn7EH
   w==;
X-CSE-ConnectionGUID: tzlJaSeuQoW9tKR/2eFvaw==
X-CSE-MsgGUID: 6lp9ObohR/qHThpJuPcc2g==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6560396"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6560396"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 13:52:27 -0800
X-CSE-ConnectionGUID: w4b7HHMqT+ezmnEe54W0LA==
X-CSE-MsgGUID: mJyKVZP/Rq+KwRcOfAYE3A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17712285"
Received: from kniemiec-mobl1.ger.corp.intel.com (HELO [10.245.245.11]) ([10.245.245.11])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 13:52:23 -0800
Message-ID: <662e3265-8f9e-4921-8740-159eea486ff8@linux.intel.com>
Date: Wed, 16 Dec 2026 23:52:20 +0200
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
To: Saad Ahmed <saadahmedcronos@gmail.com>, Yiyu Zhou <yiyu@yiyuzhou.io>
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
 <c77b31c9-3a86-4a18-8619-2b45451b3f92@linux.intel.com>
 <4fbf51a1-e5b6-4907-874a-44a746231a80@gmail.com>
Content-Language: en-US
From: Mathias Nyman <mathias.nyman@linux.intel.com>
In-Reply-To: <4fbf51a1-e5b6-4907-874a-44a746231a80@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/15/26 18:36, Saad Ahmed wrote:
> On 12/15/26 4:38 AM, Mathias Nyman wrote:
>> I asked Claude for suggestions to fix it, and result looks like something
>> worth trying:
>>
>> diff --git a/drivers/usb/core/hub.c b/drivers/usb/core/hub.c
>> [patch snipped]
> Hi Mathias,
> 
> I tested this patch by applying it on top of 7.3.8-1 Arch
> kernel with nothing else and I tested it 22 times with 10 of them
> being on root port 3-1 while 12 being on 3-2 (the port I tested on
> previously).
> 
> Some excerpts from the attached logs:
> 
>    966.525632 usb 3-2: New USB device found, idVendor=045e, idProduct=028e, bcdDevice= 1.10
>    966.526180 usb usb3-port2: connection changed during enumeration, status -19
>    967.045350 usb 3-2: New USB device found, idVendor=3537, idProduct=1041, bcdDevice= 1.00
> 
> As you can see, the patch was active due to the presence of the new
> message it brought in.
> 
> However, in all of my attempts, the controller came up in HID mode.
> Hope this data helps you and I am happy to test any more patches
> you come up with.

Thanks for testing and the quick feedback.

It appears that debounce after disconnect doesn't affect which 'mode' the
device selects.

Looks like Yiyu Zhou was on the right track with the USB_QUIRK_DEVICE_QUALIFIER
quirk.

Current theory is that device won't select '045e:028e, xpad' mode if
Get_Descriptor DEVICE_QUALIFIER request was sent, causing stall in the
previous mode before device disconnects.

All other modes except '045e:028e, xpad' STALL on that request.

Reason why v7.3.7 worked was because device cycled through several modes
(several disconnects) while core was waiting for URB to timeout.
No Get_Descriptor DEVICE_QUALIFIER or other request was sent during
that time, allowing device to reach 045e:028e, xpad mode

Asked claude to do some trace analysis of the modes, disconnects and
DEVICE_QUALIFYER requests

Modes, identified by dmesg VID:PID and the configuration descriptor length:

┌───────────────────┬───────────┬───────────┬──────────────────┬─────────────────────────────────┐
│       Mode        │  VID:PID  │  Config   │ DEVICE_QUALIFIER │            Lifetime             │
│                   │           │  length   │                  │                                 │
├───────────────────┼───────────┼───────────┼──────────────────┼─────────────────────────────────┤
│ A: "HID zk"       │ 3537:2106 │ 41        │ STALL            │ 8.4–10.3 s after first plug-in, │
│                   │           │           │                  │  3–7 s inside the loop          │
├───────────────────┼───────────┼───────────┼──────────────────┼─────────────────────────────────┤
│ B: XInput probe   │ 045e:028e │ 153       │ STALL            │ 0.344–0.352 s after attach,     │
│                   │           │           │                  │ every time (16 cases)           │
├───────────────────┼───────────┼───────────┼──────────────────┼─────────────────────────────────┤
│ C: HID gamepad    │ 3537:1041 │ 98        │ STALL            │ 5.8–8.5 s, then back to A       │
│ (fallback)        │           │           │                  │                                 │
├───────────────────┼───────────┼───────────┼──────────────────┼─────────────────────────────────┤
│ D: XInput final   │ 045e:028e │ 105       │ answers 10/10    │ stays connected, xpad binds     │
└───────────────────┴───────────┴───────────┴──────────────────┴─────────────────────────────────┘

Sequence in each run:

┌────────────────┬───────────────────────────────────────────────────────────────────┬───────────┐
│      Run       │                             Sequence                              │  Result   │
├────────────────┼───────────────────────────────────────────────────────────────────┼───────────┤
│ 6.18 LTS       │ A → B (qualifier sent) → C                                        │ HID       │
├────────────────┼───────────────────────────────────────────────────────────────────┼───────────┤
│ 7.3.7          │ A → B (qualifier sent) → 3 periods the host never enumerated      │ xpad      │
│                │ (2.2, 3.8, 2.8 s) → D                                             │           │
├────────────────┼───────────────────────────────────────────────────────────────────┼───────────┤
│ 7.3.8          │ A → B (qualifier sent) → C                                        │ HID       │
├────────────────┼───────────────────────────────────────────────────────────────────┼───────────┤
│ 7.3.8          │ A → B (qualifier sent) → 3 periods the host never enumerated      │ xpad      │
│ xhcirevert     │ (2.3, 2.8, 2.8 s) → D                                             │           │
├────────────────┼───────────────────────────────────────────────────────────────────┼───────────┤
│ 7.3.8 quirk i  │ A → B (no qualifier; config 153 read) → D                         │ xpad      │
├────────────────┼───────────────────────────────────────────────────────────────────┼───────────┤
│ hubfix 449–460 │ A → B (qualifier sent) → C                                        │ HID       │
│  s             │                                                                   │           │
├────────────────┼───────────────────────────────────────────────────────────────────┼───────────┤
│ hubfix repeat  │ (A → B → C) × 10                                                  │ HID,      │
│                │                                                                   │ loops     │
└────────────────┴───────────────────────────────────────────────────────────────────┴───────────┘

Seems that DEVICE_QUALIFIER request, or its STALL decides the next mode.
B always disconnects 0.344–0.352 s after attach, whatever the host is doing at
that moment:
   - With the default request order, that moment falls 1–2 ms after the qualifier
     STALL, often during the host's retry.
   - In the quirk run there was no qualifier request. The host had read the
     153-byte config and was waiting on string 0 when B disconnected at 0.348s.

   So B's lifetime is a device timer. What the device saw during B decides what follows:
   - It saw a qualifier request, and the host enumerated the next mode
     promptly: C, in all 13 such cases (6.18, 7.3.8, hubfix ×11).
   - It saw no qualifier request: D (quirk run).
   - It saw a qualifier request, but the host didn't enumerate the next periods
     (7.3.7 and xhcirevert, stuck in URB timeouts): the device went through three
     unseen modes and then came up as D.
     
So in conclusion, adding the quirk does look like the best solution.

Thanks
Mathias
