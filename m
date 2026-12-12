Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797095042;
	b=pMpM6VLKQIRJEu2KVWbran4E8AK64TsswwE2pKQBBzOv1/YB/l7Cx5b7SmD8xeTqmdf7
	 6Da0HBwnyOPzluHAd7Yj+9gdBIgaIgZZkoFnfxx3dxGmnDgkW7TKDRKYSfume2j8ehDRL
	 EaXDRKxiP6cFoDBSCh6E39+mWLk+Jhy1XPTywV/97smA1sIlXjA2It72qU718zN77NTT1
	 sHKtqoJAK9B7iEQSl0pS0kbP46uqddd8wtTwZ2NJdqgWEikc1WWKeDUP192ZvcgPKPl0F
	 xs7xOksKRKklePuhWDtV/gif4Cq0m/LOFFFyDHPRPqb5kaOkpjGjIOwAKtNaEyr6kjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797095042;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=efpe4ITBQ8CmjEJk7fdzpO0i8yDjPuL7SqG1KbLRABo=;
	b=W5ssdX+4oXLFoKcsp4vM8o/YVeMKM7ZSgseN9hM8JyOJB0CtT/B+RlYS6uYNvKpKgDQv
	 uv+MHDTHG7V0t4NbErXsmjGOBybNfhC695BWJ/72kXeMGeZJKTjHglUm28XTijMQLE8kI
	 OnMGmQJf3FxUO3lMjdXo4A+uhzPa7BxbBJRQND2C+ULWrJnw8Akq90WLe3g0p7CZcxnD7
	 bOXgzz3T5o7HXAxvne11z2cxlcg6djDi2SvtsOF/nfaf20cqP/PQaGH7Ko2n7l3TltZwx
	 B9tR0V9cG6s1EN1ykYUtWc4KY7gH8UxSM3iJSzjf0lbUKaKNo6GPdngoW5ynvWtSkVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l945dLPD;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97D87606A327
	for <patches@lists.linux.dev>; Sat, 12 Dec 2026 17:04:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97D87606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l945dLPD
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo1237123f8f.0
        for <patches@lists.linux.dev>; Sat, 12 Dec 2026 09:04:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797095041; x=1797699841; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=efpe4ITBQ8CmjEJk7fdzpO0i8yDjPuL7SqG1KbLRABo=;
        b=l945dLPD5ZfUuv+T3Fz1zvc/qVuqWW1DLGbPoEcNJjm4Zf5FStlvvDSGNC3+1QTzaS
         V9TK4/mjvOW0EhgEylGE1PQ4sZqG5qgCg4JLFacOHi6CEzTUvgz3erY00dD8825HclFG
         aeCCq9W6ebLVTy9L+CH5X3prX5gDCsFSvd6eHqXUxxk5Fqyc+b3XQy8tySoxmwZ8Jo46
         X4MTOgyypsPunowbrrms/aWUvxfgghZy8s3CoVVA09W3cfNVUaVXrGEsdR35pAAg5LEM
         n5asvJGwJbHDKDwf53pxLvpKIdl03vHc149Ov0xgzECLIHXjoPXXmgHAoRaA1YAPGsR4
         uXYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797095041; x=1797699841;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=efpe4ITBQ8CmjEJk7fdzpO0i8yDjPuL7SqG1KbLRABo=;
        b=ycx11dIQzYV0VICBeE2cdGksrtxuPRpl9yD2RppP+f8PwXiSIOnOcyZI0/DsgfhpPQ
         3qbOS4kkoOCs5ROBX2Z1Zco7YBioiOUL0bMyjpeI5ElegVQnoHqkLJGynKfOVnaY+dLI
         JrO2g9D/7kXH2j3LqdzVXVY/k0msCe+JdJYb1k9Ngv0zclrjczaRwIm7UBeEv8jNMKTG
         J+X1AUKKHY74YBc3xlWEC2ZzIktc9u4UDfSGS8r4WRm2FTBu8ZZ42IQ9AR0EZgv6NMRz
         e16X+1seXfach3xDXLL2jyg+hStKtgxjic8D1OCd28wC/DG7SfLde3rOWfCkT1LrvmkV
         A1lg==
X-Forwarded-Encrypted: i=1; AL+hErHMgEXyzdsae9PlU1d2g4l8Gupd71k/VY+OCErK/ggo5N4lkTzPjPrdxn+OlvRZvvRffPwqp/tq@lists.linux.dev
X-Gm-Message-State: AB4q+uEKwFXDX/NNeRugXOHnDiAOp3LYOD9hiqGciWjfSgFFVaLrCiYf
	piC202Mc15o5RNsZ9yX7ipaHFxen/Ul31sJNJPhv8ESfRFXQM+i+g+j6
X-Gm-Gg: AZFdTZeIKyKN7ip9ZMNupjT/IMqjhu8XHTS/0g7USD02azvr9YOyBFZRV31OVW/ycS+
	jD3NEixhkNDEcJ8M9EmVTcmGRkhk3M9T04qzgGhsw1RZgBXRCE9WVhTjcs9jzUhU+ykapS48T+6
	pesw1JgxZP0K/eR28GiKc7MlqqL4cb3lBN8LP62v99IcnL3ilWZINO6u9f2zUz/QlKsaTlhLdv5
	Me6yLcrMTHXWfwgHo+wck6GUaxp51HTxjkiJa202GSKD70VjCFFq6ON6XcZsqoOYvpbz3Gfead/
	eSvWjFqdDL832aRyH4oU16OP40xuJnl3F58FY2idxp247co2ErULxKn0PegaXgnVI3g4gfy8ckD
	usT6v4be8S897e5rzaJ+G+bIQ1HA0JifyukYx6NscAcOpk+Oegk2X5MtdYSaQUQYkjQqRPfbWAR
	PbH6lilIM1fRODVtoz4Wjn95ATfC3ty/4sMLbJMzb1HwK8tab9hMQyhCTxSLM27VCY8pGjyTfl4
	JBOK1Ka3i9S1Lf7aIdHV91DSGidrogSURjLjS0HVJywCeBItlsg7Lym5TscUdTu3PHI+AOFutZk
	Q3jeI57zIZuPF9tpp0MR+vyBP2F6EpvIZnmS3UEPapLI8DVuyo7Pmb90mROq7Q==
X-Received: by 2002:a05:6000:2995:20b0:4b2:1d92:211b with SMTP id ffacd0b85a97d-4e4b56192c9mr4105014f8f.17.1797095040778;
        Sat, 12 Dec 2026 09:04:00 -0800 (PST)
Received: from [192.168.1.88] ([72.255.40.119])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b33eesm13869243f8f.9.2026.12.12.09.03.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 09:04:00 -0800 (PST)
Message-ID: <4c4fb100-4850-4e10-a64d-b50f1adf8aee@gmail.com>
Date: Sat, 12 Dec 2026 22:03:57 +0500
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
To: Greg KH <gregkh@linuxfoundation.org>
Cc: dennis@dsine.de, mathias.nyman@linux.intel.com, patches@lists.linux.dev,
 sashal@kernel.org, stable@kernel.org, stable@vger.kernel.org,
 yiyu@yiyuzhou.io, linux-usb@vger.kernel.org, regressions@lists.linux.dev,
 michal.pecio@gmail.com
References: <394c5518-a492-4bcb-8ddd-3918505873c3@gmail.com>
 <8d14d0dc-f45c-4c0d-9677-71eb3ff6512a@gmail.com>
 <2026121226-rifling-princess-ba0b@gregkh>
Content-Language: en-US
From: Saad Ahmed <saadahmedcronos@gmail.com>
In-Reply-To: <2026121226-rifling-princess-ba0b@gregkh>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/12/26 9:09 PM, Greg KH wrote:
> On Sat, Dec 12, 2026 at 07:19:24PM +0500, Saad Ahmed wrote:
>> Adding linux-usb, the regressions list, and Michal Pecio, who I
>> missed on the original report. The full report is here:
>>
>> https://lore.kernel.org/stable/394c5518-a492-4bcb-8ddd-3918505873c3@gmail.com/
> 
> Always properly quote emails, otherwise we know this is just a
> LLM-generated report :(

I am sorry and I'll be transparent about the report being LLM generated
(this email however, isn't) but not properly quoting the email was my
mistake as I used the mailto link without knowing that I was supposed
to quote because this is my first time using this system.

I read the whole report before sending it myself and did the testing
(switching between both versions) manually too. This regression
definitely exists and I have currently worked around it by downgrading
to 7.3.7.

Thanks for all the hard-work you're doing. I'll be writing every single
email in this thread myself from now on and make sure to read the
guidelines more thoroughly.
