Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797110137;
	b=YZGSDbal+CV8SJ8kiqGWOOax/uSNC1v9PYYrm3Vbj6dpf/22gszec0wdl1L26cAKV87G
	 R59L5ZRWXq/GzdHD2X5+hNI0lw7J9ACJaQ6cVDKslB2TsiQQ2RnCVqlKAkjdOgswkFB1h
	 1suaegJZk8Xegqq6Pp20lgGQlNkmKYqEZoexXuwvEJjMnWUIRJ741hE64MmYUQLPzf2FR
	 ipoVefh01HpjYvW/eF0aketg5yugy0tdpB8MVZQVhbGNLVVM1aUTUeTHZJT/AGW+gixyr
	 dO/q4bG3+FyvYZmzYmyHXMKKtti3Z8YWVCbGvcGV6HpL5AExMi8Ds/Sp8te6CK3lyRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797110137;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ONbjQOWlqQuxdpu8WuSelCBIwCDODYh3587Cg23rEvI=;
	b=dSz6y75xH6QUAq746l5V7mHFNomfQNgcwHMtBMs4CbVmQGadxO++9pkFwi4wH7e4L3Ps
	 SHezv5qy1+xR7iwZqqqXPSQUg4W2yYSuRlSF6HdbmVIjKVP6VFei0TVsKkY5N5wvWjsi5
	 Zzvysz1G2OJ7d7GOSYtj493S8fkG27UF8WdDt66/Rd1pBiT1a3a69z63E/3hJG37XdV5L
	 YExhvvSVpRygH3sptrSYI9FstYdDOFy7WCkHsqNfa722hWV2fqmridGiBie0NtOKDg23L
	 rxfrmmcuAtcFo8gmcA4MqsRMR6fhwGiuPNnEu8e7MgojaxXJ9ppqBpVfrT4nQCaWe5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="G6qBjJ/g";
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A2AE606A31D
	for <patches@lists.linux.dev>; Sat, 12 Dec 2026 21:15:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A2AE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G6qBjJ/g
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so15709385e9.3
        for <patches@lists.linux.dev>; Sat, 12 Dec 2026 13:15:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797110135; x=1797714935; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ONbjQOWlqQuxdpu8WuSelCBIwCDODYh3587Cg23rEvI=;
        b=G6qBjJ/gwNdeTWw86MaSKJlso8pBVSoKngYcKSa9d18bccxhPdQ2tbPFnQZQWKSFaA
         WH24dr2Z8OMCKPI5TBmBVd8EAm/fa3053D5DBFy0nCnMDjh5NrCbIpFqClYKD3r9JHJ9
         djRLmV1xRjNbzZRzI0EF4dECruO0vzlHX/8pLpZRHaRI5ciC//bZEeVWexcaOVRVCco2
         G1HPSntWovxby4smEyatqUnby2GmhUauOPkWnEwSa/kqWdSxWImkHkJlTDr0s6yq5YJR
         h9sDxNin1+hQ8cEpFSrJXRpA9W/UjajY9FqwGV7Ln35GZUxpxTB9xKigOGyVYyZBz3JO
         p6Mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797110135; x=1797714935;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ONbjQOWlqQuxdpu8WuSelCBIwCDODYh3587Cg23rEvI=;
        b=PggUxojSi1mbIE7dTHusQiMTFP63lagqBXww0SzzrLcKCTtN1g2NIongZmhUx0PqE8
         evnteA9LxulrvBeXMD28LGH5zIQ8YjopJAhx6l2yjZ4Oud3BLIblZsDuN0mhg8OASVlM
         O9OW+K4Z72Q9FKaOXso9ctt8TqavXTSx+xuoB15LuY6P6F9jky25Fk19ZbjF4CUhh8e/
         MyKWJkwGeKi7GeOoY5FT5YT5imJ8Q6c1x6x6+mU9VhCJ0zFltzKNz/Cks+xEYGKqO1Qm
         Abiy7o0npfbmdUtRXP2fSI36Mvb++jP77QUoiz/cPAJb85tQIf6E9/7QUHv4cRWnCukO
         zjDQ==
X-Forwarded-Encrypted: i=1; AL+hErHhnNYSELRp/xxVW8LG8dXfpQQNvM5wR7EV8yGAgviDU4TepPIB52AqLhdWhRn9kIN07ERcDGsO@lists.linux.dev
X-Gm-Message-State: APuU4Z8TxrhVHXXbpQKhFWRFUntH550lA91LOJcyid8wZvT5Jras5UTf
	M28v1cZND2JUKWregWlrXiI7nqWCMYabGMIyepmYHI4FsTFyletUOWn5/HOk8w==
X-Gm-Gg: AZFdTZcHsraqGWMI94n9H8wO3+Dp43mAR8+XnNQcQeY95LV9SIREtLYReGmGf6KXVlV
	9fnf/vbYiHDCai8Vt9jZtN2rjLw9cldk3y5XiRdks/KtFH+V6KBVO0SHNLpfWEFji2zN3rHwfm/
	vUSir1P4L6xgEs3fRuMenQwiOwPIAgODKzHJA8MNDtvwCgpQBh1uiFc+r0lrGHMaY0oPoWL4wk7
	EdKCggVEJqSVAyNeJHr/jTn3+zlswft7uc4b6KGIy4q4VLO4YbT2tJE8WoaGhKHrVrcXw40OYAS
	O4h4a55XBars8US/54xBzaz4Ta7MAvkC3jt69Eh6BfLmWqBRL8Mrb/yRJvij0nKuhrz65AWRG3y
	F//wFzIugoD7nLMoQG7pBagLC/+ieHS12lbIEBPXK4tm+P9k2Ed9Tx4wKxeJ1hGw6pRxdDSoQ7V
	Cv3rrp5P60FgGKHjFxoym6tPyvYZ++bwsupKBPBT5g5omWvYMpXGqqt15DXufle62//fJcDZB9r
	4sJIGWJKSeSZj2EFvrGcAYrgP4ACsqZfcqLCD912MBQkowoJRw2vfy7C22QStd7BePA/bUKmEab
	GvCr9tDypJy8Qm/1g8KaDOBVFaqNm4daNLeRiOit
X-Received: by 2002:a05:600c:8b0a:b0:4bb:5f43:23bb with SMTP id 5b1f17b1804b1-4bc368d30ffmr32794615e9.33.1797110135408;
        Sat, 12 Dec 2026 13:15:35 -0800 (PST)
Received: from foxbook (bfh136.neoplus.adsl.tpnet.pl. [83.28.45.136])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28af70b3sm139979645e9.5.2026.12.12.13.15.34
        (version=TLS1_2 cipher=AES128-SHA bits=128/128);
        Sat, 12 Dec 2026 13:15:35 -0800 (PST)
Date: Sat, 12 Dec 2026 22:15:44 +0100
From: Michal Pecio <michal.pecio@gmail.com>
To: Saad Ahmed <saadahmedcronos@gmail.com>
Cc: Greg KH <gregkh@linuxfoundation.org>, dennis@dsine.de,
 mathias.nyman@linux.intel.com, patches@lists.linux.dev, sashal@kernel.org,
 stable@kernel.org, stable@vger.kernel.org, yiyu@yiyuzhou.io,
 linux-usb@vger.kernel.org, regressions@lists.linux.dev
Subject: Re: [REGRESSION] v7.3.8: xhci: Xbox-mode switch of GameSir/Zikway,
 2.4G dongle fails with -19, falls back to HID mode
Message-ID: <20261212221544.03471703.michal.pecio@gmail.com>
In-Reply-To: <4c4fb100-4850-4e10-a64d-b50f1adf8aee@gmail.com>
References: <394c5518-a492-4bcb-8ddd-3918505873c3@gmail.com>
	<8d14d0dc-f45c-4c0d-9677-71eb3ff6512a@gmail.com>
	<2026121226-rifling-princess-ba0b@gregkh>
	<4c4fb100-4850-4e10-a64d-b50f1adf8aee@gmail.com>
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sat, 12 Dec 2026 22:03:57 +0500, Saad Ahmed wrote:
> On 12/12/26 9:09 PM, Greg KH wrote:
> > On Sat, Dec 12, 2026 at 07:19:24PM +0500, Saad Ahmed wrote:  
> >> Adding linux-usb, the regressions list, and Michal Pecio, who I
> >> missed on the original report. The full report is here:
> >>
> >> https://lore.kernel.org/stable/394c5518-a492-4bcb-8ddd-3918505873c3@gmail.com/  
> > 
> > Always properly quote emails, otherwise we know this is just a
> > LLM-generated report :(  
> 
> I am sorry and I'll be transparent about the report being LLM generated
> (this email however, isn't) but not properly quoting the email was my
> mistake as I used the mailto link without knowing that I was supposed
> to quote because this is my first time using this system.

Hi,

Not sure if Greg had an issue with how your original report was posted,
or with the follow-up which only provided a link to the report and no
quote of what the problem is.

Long story short, you have a dveice which worked on 7.3.7 but no longer
works on 7.3.8 and you suspect that

  6895dbdc19d9 ("xhci: give back TDs and clean up ep0 after disconnect")

is to blame. It would help to confirm this by reverting the suspect.

It may also help to post dmesg from good and bad kernel with xhci-hcd
dynamic debug enabled. Just in case, please use the same USB port on
both kernels (doesn't seem to be the case in the original report) and
include log timestamps. Enable dynamic debug before connecting:

  echo 'module xhci_hcd +p' >/proc/dynamic_debug/control
  echo 'module usbcore +p' >/proc/dynamic_debug/control

Regards,
Michal
