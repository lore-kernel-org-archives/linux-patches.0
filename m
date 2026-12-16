Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437824;
	b=2eHIUbFAZ94SdX5IraMnfx89buwZankmUI4Z6Wk4Y6NSY93cDKtb2e/C0oeSOFWs9mn+
	 +1hmpEMw7qopwmIiMkoyvcBhTMz5BykNzx3nW4Cwa2GcBSO+Ixa0RVHxClmHVVCaa4lqE
	 WGCJgFnGP8yq73JwqQKWL4acTjkqAQ9LLlwI64jz1qxT2g/hPZTt6Y9Yfk9dsPLPon7uU
	 pVva4jrwhOAeS5S42hNS4r2kM1XxcKltou9KABvXDl3J+74mvwI31rthFgRlFk9KdjjbX
	 WbUQEfb/RnIdQp8JmCOmZTgnFLgomPxBH/JsBVK1Tgpagtku0+G5cwdWIH5ibFOLNMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437824;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=7mo9+N1gb9Pcr60PWWgc6NZmDYlqgfED77J6knHWfUU=;
	b=H+FDmmsk69x0zuarTs/twoh4bXHfEDKE31ffj4kqs3EWvNHf0GM5IG9zssLP0LOQaCqL
	 n5cYZpd/gHNUdTonUewsQjZA5BrzuRT7/brQM3jyzRO/6sRK5dGcW40pIMCHWy4rcamKE
	 U8yfjwDEB3u0mKOSosu7DkBVtZPyoxzqUGGG13UiIQJzhVkWo9xrmcnI16p0NNK5M0GEQ
	 i2zynapvJJe5Rgm5yrmAjw4mtPBwvqJCd477dwgLyz4s7aEELQq8MsdnisIDiZnjOpE3S
	 Wf7Cmy0ptTYHL+FMsEfQB6nHzWw94uoOivmVAytq3pbuUybfjsE3WvyuzENTQ2NUswg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=h4eCpnQY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75FFD606A331;
	Wed, 16 Dec 2026 16:17:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=h4eCpnQY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CAF941F01562;
	Wed, 16 Dec 2026 16:17:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797437824;
	bh=7mo9+N1gb9Pcr60PWWgc6NZmDYlqgfED77J6knHWfUU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=h4eCpnQYTke1PHIhy9nes3Qje5hwjzxTBR28I577JzpDxVauWtTK0EQIC7T1xUm2n
	 PxZvKzFQBFhA+mMpH8xftGIn/QT+KT0iMS1ewxagIWkWA54HToVkWfW4N5k8pdLo77
	 ucfACFMhg1akSYKaZV5H4FwYMswsqzvTYqrstuJ4=
Date: Wed, 16 Dec 2026 17:13:03 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Gabriel Almada <gabriel.lmd@gmail.com>
Cc: stable@vger.kernel.org, patches@lists.linux.dev,
	Maulik Shah <maulik.shah@oss.qualcomm.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: [PATCH 7.3 1119/1124] irqchip/qcom-pdc: Add purwa compatible for
 PDC secondary mode
Message-ID: <2026121631-snide-bartender-3603@gregkh>
References: <20261216145342.712504757@linuxfoundation.org>
 <20261216145410.906987165@linuxfoundation.org>
 <CAOusNrNAzdkhDSwbVib+4J5wQYr2dFoohpUADjkR0w3_bqHuzA@mail.gmail.com>
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAOusNrNAzdkhDSwbVib+4J5wQYr2dFoohpUADjkR0w3_bqHuzA@mail.gmail.com>

On Wed, Dec 16, 2026 at 01:07:37PM -0300, Gabriel Almada wrote:
> Hi Greg,
> 
> I built 7.3.10-rc1 for arm64 and booted it on a Lenovo IdeaPad Slim 3
> 15Q8X10 (83N3, Snapdragon X X1-26-100).
> 
> It boots fine, and the hid-over-i2c interrupt storm that 7.3.6 to
> 7.3.9 have on X1P42100 is gone with "irqchip/qcom-pdc: Add purwa
> compatible for PDC secondary mode". The three interrupt counters
> (touchpad, touchscreen and keyboard) only move when the devices are
> used, there are no "incomplete report" messages after an hour of
> uptime, and the touchpad and keyboard work normally.
> 
> Tested-by: Gabriel Almada gabriel.lmd@gmail.com

This is an odd commit to respond to.  If you do it against the -rc
email, then the tools will pick it up and add it to the commit when it
is made (if you put the proper <> in your email address.

thanks,

greg k-h
