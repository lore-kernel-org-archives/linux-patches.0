Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797924295;
	b=4xXWA41imqj58TC746SttgTzI1pzoTLxE4tLFtY+cwofjrsZnBEZ2R9uI/bz2m0awqTX
	 BR+wy0lb2WgtL7PRxEY0ok4NfjAcAm9LHXvkJUugciFDzLLWwpIFbaLCBk1dgn65G1e7Z
	 u9/Ctj3rjCobXXwjt8BdIvpH4hrVaOYvBML+uXUIWjKGeKwZMWXY0smaZA/dpMji2S+pa
	 lgCeV7OAsAen01O5Jk0xzcmva67OPN5/5Frpb9tTZiPH/wUQ2QS9i8TUzxP4zh/+K10tG
	 ZhWLN75UD5aqCiaO1NaVWk3SJOLzi1l5GYAq7olJYNPKIoc9KWMfn80XWNAdJMIi1gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797924295;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:In-Reply-To:References:X-Mailer:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=VSicwC4YQs4G9XaHCbMNz6ae2aUHpJra6Hh69Lla7Pg=;
	b=eHzP/JyEUZ1EVdUVdKf1PK6JW4lJv8YmU200MdGVmK2cLPqZx/Ts4wCy/1hkuoTO36DA
	 FOPQ+c4IEab9Bx/dZMu2mEVXcEC7U7F2vtEeLGMaiQlPa8BtTUeJEi82wMBbr1raIjIfQ
	 Tf1g6Vb0jcit3+5Lqc+KCsSt3+245UrRw/MX9USqVMp4M/nAj4XXF/QJKus/zms8rpQoz
	 JzADUE1kdNPG/5LL1XkdjjB667j64XCVBftTroj4k9+hwjL3AS0JVYsNZ6xo3GQs67V/u
	 iU/GpyaKwWmV9x+2wqzyEuZWdB3Npk6ec18x1i4OLOzsGaBmA4W6FVAsS1OOEqjf9yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="tV3/Ry3n";
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D2AF606A31A
	for <patches@lists.linux.dev>; Tue, 22 Dec 2026 07:24:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D2AF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tV3/Ry3n
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ef23c94113so553870f8f.1
        for <patches@lists.linux.dev>; Mon, 21 Dec 2026 23:24:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797924293; x=1798529093; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VSicwC4YQs4G9XaHCbMNz6ae2aUHpJra6Hh69Lla7Pg=;
        b=tV3/Ry3nV+kzGYuHY/MzmoXj83OEeHg8spoEyTgiZA085LcTT60YvPX2robaQXFNE0
         I4wVFlsh82IXFZ9pjoUg5hIFyi+Ganfiq7PvILbsXxgMm7soGAUTQUee+civaKSrjoHB
         HxZvXrrMupQtqCZaZUt747H7vALZHOEXs7NRFUBhSEy0FrBLqKPKe3JYeZllNlPifPz8
         WPfc4djaMFTj3/UjGwvPF2ARZ7+l41EiwzvdYs3JXCMqskj1FD9womnr+hf267oXAcGx
         eIcIZkOyp9bTJDJpKirIUthc5pHCQ7MbG64617FnblFXb40ijfDqtB+hjxRuMaFaydel
         3r+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797924293; x=1798529093;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VSicwC4YQs4G9XaHCbMNz6ae2aUHpJra6Hh69Lla7Pg=;
        b=Oixf554llR1kWGZP6arSsi4B0xc7Hys+SLyUpLeo/s5ImlGIZyJMiEG3NwkPmC7NiZ
         bzqo5PSDPkQiw3Pjfku4zo0mjs75kXVwVFxSykNNnqFtVsE/lwG7hnrUfyXmlN3mIM1B
         bA0uXTBdpklorGYu80QN48gDLsMTVaNFayFUiWlgbc5ErvivvW/tWt/piHhr0fnC3v5F
         7GQB7jUvgDWBg+PK95WvgdwcgWoasAwezusxcQGysP96lPoYvtpf2TUFEjUYUHfaXWHt
         L9P8SXvJQDFKZaJghxe0DmKbpJISWPzWLiHEQuo7jhsgE03XAduOEDkFg80aOx2vVHdJ
         4hKA==
X-Gm-Message-State: AB4q+uHCoKi7tfuTOvHp4uPlvZiXRBOYS3JXb2dxfzvOtlsJVFC9AZ+l
	T+/FRoUGSXdIOpBzcemlO607oxU92R5IbQDNexZdfjK586vApSpy7yZz
X-Gm-Gg: AZFdTZcxKze54YKKmt8h1QW+5AEd5XG7Joz7LQNAs61P8reTSY4jiNlwtonu7FTug+n
	QgfKbAoB7h17ORLnrlK+qtVLfECyY9mMMYIn5dda1R8rgKtWbIXC9iXAli4BbNz8Hy5f1Mi4gb0
	wEEMWwyGrprO9bEdsBoglxdBl15wl0R+Ejt2tgHl3QALkZkHvML9rYDIw5WTWAPjFICRChhdsG+
	g4UN7xTh6BGmFGOOXZ5vploTjoOnd42L3Sm1VArb/hsvpOhsvtweuod/Kv5Yo4kZ7wIoDTldIMx
	pBn9q+jgc8wngLrkEfrnZy5mtu+GvpAIwhlRZzrH67sbXhQ7IMEgePrGmIhZL+DSRIMWTy6gpIw
	F2Ay/rWDMm02Y1flIj0w6ZmhoOULJk2wT38DKB0VEZTtBptfe/LuHM2mv7xlKqIrTM5MdFQbRoY
	DyjKrmQZUTJMiOAzhdddiSGfxkrewnCLSM4l2T3dYO5LLBU5nrv/hI0Aebis+X+LMjD03hLZgix
	AGucbUIrhsNHS3HNF8eg9RcVzgxcWnAYVS3bupClLRQxm9nEya+27oX2zcKOruiVDMcc+LsWhs3
	GpJzqqpaQl0Q8SIYrNkbHKjwB2jnpQK0YAZUq6P+sABA2J33hrYN2jVcIUOx+HqaAkuiL/tPjKp
	b
X-Received: by 2002:a05:600c:1489:b0:4bd:99c8:ffbe with SMTP id 5b1f17b1804b1-4bdccf54b92mr33018665e9.7.1797924293128;
        Mon, 21 Dec 2026 23:24:53 -0800 (PST)
Received: from pumpkin ([213.122.47.161])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f01653ea71sm2654281f8f.13.2026.12.21.23.24.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 23:24:52 -0800 (PST)
Date: Tue, 22 Dec 2026 07:24:51 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Sasha Levin <sashal@kernel.org>
Cc: patches@lists.linux.dev, stable@vger.kernel.org, Greg Kroah-Hartman
 <gregkh@linuxfoundation.org>
Subject: Re: [PATCH AUTOSEL 7.3-6.12] soc: fsl: qe: drop
 GPIOD_FLAGS_BIT_NONEXCLUSIVE
Message-ID: <20261222072219.4a8c48f4@pumpkin>
In-Reply-To: <20261221171316.1184659-1-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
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

On Mon, 21 Dec 2026 11:48:36 -0500
Sasha Levin <sashal@kernel.org> wrote:

This set of nearly 1500 patches got copied to lkml.
That doesn't really help anyone.

David
