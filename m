Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797022252;
	b=k0afZ/ZjVIf7xgSxikQchlCPRelBpZjSwxAkRcOKmk9qkDadZLGxnZ2PLqf8BSLRdGg7
	 ct0llWO1dK5zLcuzgjsj3e9uF+Ss1VCVbV/oMBt8IOt30LCmC54m20HtbGNmR7fnUC3+j
	 iM4njbY84o+nchZTYzWYFHSgZMXTEGF2Sq5iEYhV7qoRrvPrnuN1SIMky4p97cN/ITJyq
	 al6qfWSLiLA8NwNu4KjKDwKTLNfHVY/voniojh6ZZBpUryazV4REQ9C0y7V6uPLFoxbi5
	 jqW0WEP/J2vI9SHBTQIABlEmJRs2VfdtH9DXXKqfIvfUNGoWLwqQCeT+U0jD0SsHlqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797022252;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=9yP/B87pheVXEr2XCUwVK+u3Rq/84GGLcJk0H2KU/OM=;
	b=vEhDbs6i6kOV31Sxgl8BBxUufFBxokUWqRnqbmsbCjesR17o4M39F7cK1SHrSztGpl2r
	 rpppsGSXv10LwgqDPYkkdMaLELLPdK8hZFMQyqlzFduGthZEP+IRfinMj8yCWgiDYGvW0
	 Mt21TyziiIFTU0E/V67Xyqx/c/9AK0ElqIZHyphaEzIfoBWU8yNWmJ72OAYGJ8bTQVnCZ
	 sT0OhY4F1H9Fsy/hQnuIaRXuf7+/jAVawRCyTkAnTo32z45Qdg3FRUeA2icg6MG8LG4fq
	 RlRkGCRcLeDbUd3+10V/IU2AOnxTbTE0ZLfFKPhEB44LjIEfQA+1ckjNGnbw3iMLjtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pW540joo;
	arc=none smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8AFE606A327
	for <patches@lists.linux.dev>; Fri, 11 Dec 2026 20:50:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8AFE606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pW540joo
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-55c48582654so14457161cf.0
        for <patches@lists.linux.dev>; Fri, 11 Dec 2026 12:50:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797022251; x=1797627051; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9yP/B87pheVXEr2XCUwVK+u3Rq/84GGLcJk0H2KU/OM=;
        b=pW540joowaF3ZYCbcCin5jRom9IFDRpELYaadO621nBSDkm/fofv7XG9ZKzbqAaE3o
         jyPZ7Ot/oUYQQ3UoYb8VYAv1Aam3q1bUUC3VS0fwiB7Z9Kkj06F11VE0BYsRhdIBco5u
         +prkHdUgLzRKU6vQQFXoNsm6BtKIr66wp39muNLLK1ewaxRdw1uGB7mO2F+KRXbaidpM
         lbVSZkL4DOlpoKC9ZaW/QRrFzL2KmUp113AsrfUs764GqEmSmYpFu6OT5FPMW9nvRScf
         NjywldV07Ha6RmT7euJUDq1e3gTdwCEipOOka5fQrVlMkF7cPgD5LPpip4XD5oNRvmun
         ranA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797022251; x=1797627051;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9yP/B87pheVXEr2XCUwVK+u3Rq/84GGLcJk0H2KU/OM=;
        b=vZnZCr35Z4zbnIRdC7belKY4svbux1dWfm9gBrh0teGT8BUqFnfzWcCOnFHsmdKL8C
         EOrQtdqBA3nPwzQqwC7nl/oLpe9ybV+DTiGxBprXF7z6pQhhW2Nl2b84bLG/NbThmhtp
         13DpXpUza0iJ6YrDBS2jJIePuc29/2v1LaCUuAm9zsPIgaiosJCymyBkFoyxN3HYEFcj
         9oat0BKoUwbLEMw4i5Z4vuXQG3EOCCsEhI660aIzSSQDJgr+y5atSkCrOFwirMlbB0h+
         7SKYVd7/Cw+WFPTLQEmV69C2hNdJylH8ynI1z1gN3R3wdjSyVFUVcYK73TFnCm08sOf6
         OQEQ==
X-Gm-Message-State: APuU4Z9fPMYdukmwdzF0K06AyN1ui7t0CrhQaseWcPczAcpQDZHizw67
	qWjJBQmf16Ir57lDbqMR5fEDbejqliAGVgq8Md7zpgN7XSYBkFRU0YYW3PYGSg==
X-Gm-Gg: AZFdTZcw8SiE1B0TH9L2vF5MXnAZM2ObaOPrqhH+qaM75YvbtoD94TJpTEbE1PkVNLS
	bGxZGe0tAA4yKArEWoxvjMbbxLkZ0ah91IER9tsnakVi5R3YcTDh8mJ+rY47GXVjM/TpDuNnIPe
	GQW5B3jbqcRAH69MZyYwetKd+QfwWtq4EQumI8e7nNLjkjR/HUjB9zKN7LZ6Tbweg3a9utQqWBQ
	zt3k7kH1JaSwI6vH+qwEiH5v+qX2zUHc++82eeuSR+rmdlhjwE8LBv6kFeimQdVjKDXwPk3KYDK
	1a9fG5hrTjBd/WBedTr3ENndAb0teAzjl8EC6YerGbpdmvdMd+30bxfq4KO60Y7weirWKxawXIs
	ahjpvgM7I4DREQyZ9xefw3sOZfJy4UGGqWdSj7Ux3sNxzTDCYQk8XsNUXleSZjl/5O0o6bCYwD5
	uDIDlL/ah9LDQgM39acBZCfwJoZhM86Ao0HvofB5f2ACxtbjIYK+Dmzu5OhLeSv1ZhYO86sMdet
	g944Re/ER6MJ9OrmBGNqRtLS2KMng57foMb5eXhNX62x7F2YslT7oNvfrSo+qrLafnnpnUgjQby
	ceXjbDQ8Kkk2MXfoRX56yilBlj2Dz5lNJZb7UKomzlpWBCWs0SMxL6Bh
X-Received: by 2002:a05:622a:1a85:b0:55c:d707:5993 with SMTP id d75a77b69052e-55e991f058bmr62412721cf.55.1797022250779;
        Fri, 11 Dec 2026 12:50:50 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e9a761e15sm24165781cf.13.2026.12.11.12.50.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 12:50:49 -0800 (PST)
Message-ID: <b169fa75-3862-4e63-9db5-703e8ce3d0ce@gmail.com>
Date: Fri, 11 Dec 2026 12:50:47 -0800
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
Subject: Re: [PATCH 6.12 000/588] 6.12.122-rc2 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org,
 hargar@microsoft.com, broonie@kernel.org, achill@achill.org,
 sr@sladewatkins.com
References: <20261211105209.181041834@linuxfoundation.org>
Content-Language: en-US, fr-FR
From: Florian Fainelli <f.fainelli@gmail.com>
In-Reply-To: <20261211105209.181041834@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/11/26 03:06, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.12.122 release.
> There are 588 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sun, 13 Dec 2026 10:51:03 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.12.122-rc2.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.12.y
> and the diffstat can be found below.
> 
> thanks,
> 
> greg k-h

On ARCH_BRCMSTB using 32-bit and 64-bit ARM kernels, build tested on 
BMIPS_GENERIC:

Tested-by: Florian Fainelli <florian.fainelli@broadcom.com>
-- 
Florian
