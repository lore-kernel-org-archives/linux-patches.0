Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797689425;
	b=1sb4uHI76+VCH1w/z0vTWjht2Ov6dg9BrMHxSnlEETJgrc0CtPtu7nQQeYtUJFcUGIv1
	 wdWI/xQVvjpBuTQpd6BAmPDq6Co43Z7aSof+nlFbpOFF+M+j7noYRmJDz2Wi9Ri6Q7G0F
	 WHFtV2iVMe/ZVMjFTI4IB7UmnXPf02spCrSsFHm+A0jAlpo0HC7vde+lsXEB1Lqz7aoBu
	 RVWc22umYz3fdrM/JHQcRbvp/YkLi33Eh5loYTkEcJRgXGL2KoXtU3Stgrx/A+NxvnJS9
	 VfPBnqko5z2gwpWRYa52yDVsVpdENAsZzCTZPO6Pbiijhw6f1UA7JE2dCljTaqq9Jhw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797689425;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jbA9FLNlwJVAEkjqw9Ck5QySC8Tj2nL5kLIWmh7wwcg=;
	b=SjRHlfKJ8i0Stm4v+3YrbEz5MSsgw+MiTxcu/OzsGsFdNr8oXAU8IHCFWZNOd192yEbX
	 WLkWMOU54zxxvUs93GMr7SBu2/SCOQpJR4RF5slKH0XXEXWZX2YK/3vYnvITRggd1xrJ1
	 7qBt+D82Zf1RMNNEbHs4Pstl9ZXPNzwEI31a5BJESeTpMLJ+3PnXLe8D/bzW65t/Q2M/A
	 4NMlqoImhXuYupQGGo7O+9OJ3PP431MGU1ICkR3CFaNUpLsYbdYVONYAoCNzqkz8Pez3s
	 xrOvoGX9Jfj+pzayZ2jIdXg95zwsZpk0he75cPpHz8hbgfrfvs+VNka9fj/PMJtGbSg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rbo3LKM4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.170
Received: from mail-lj1-f170.google.com (mail-lj1-f170.google.com [209.85.208.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40018606A332
	for <patches@lists.linux.dev>; Sat, 19 Dec 2026 14:10:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40018606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rbo3LKM4
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3bc583ed90bso3147881fa.2
        for <patches@lists.linux.dev>; Sat, 19 Dec 2026 06:10:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797689423; cv=none;
        d=google.com; s=arc-20260327;
        b=gGQO0lCuwIV5dTsMksXBO9X0WkJ+exL/MaAT9m6PiEUkOoyf6s96MXkkmzCtszh5Am
         jilw8RGgXdcQvCPmBOINhRxRwTifKOxYAAdoiGWSSujKDimdiOMQQn9iBnoT34VgocMl
         PcOLg8UEIq0Sa2R6Xm5RYYtRfrd8bcv98M9GDaiKN76gS5WKZ/PEkdhy9Q49dv0wa9m1
         eV1TOZGQqWXlyjsMhg6SFPnJooJiwb79ZXyKXpWr8WTYm85F2aE2u5imIokG9vmkb/JK
         SRU8vL69Uw1r8rvmAOnJQHigdTU/X0NDOYxzDJLhwApAAf2ib2hfMn/2MDD66YjHyji+
         iheA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jbA9FLNlwJVAEkjqw9Ck5QySC8Tj2nL5kLIWmh7wwcg=;
        fh=8kN0NLhRrnofVa82BCRWKpPxNN/foQBY1MVLj44OMz0=;
        b=senf/P8wX66+CJV6X97qRpreFrhWZx3lbGJpApewAic6oM38w5I3MvYxuZHLY/Zhnk
         3QrjPu9VPWRvetIrudZynjekWWFQarYm3GrWFt22CDieHQnDmmwOdBkHok7XxibwcbIG
         M6h7aPKmKaWPriWPYDkjEBWLkh/O3GUie7ZJvwbMfeudqvAnPrFnFobMNmTHVTnJ7QXH
         AvuPNXNoyaAid9bE28xUcaLn9N4gfbv6mP5CqyHkSxmigTE8uoiyminlbBcnZluHOECP
         Wsgre6nRvy1grp23BJMCf4PnPv0HI//d2irdyNYrEEwqIkLItHk/E9NZp67kcXsZZtk3
         /pXA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797689423; x=1798294223; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jbA9FLNlwJVAEkjqw9Ck5QySC8Tj2nL5kLIWmh7wwcg=;
        b=Rbo3LKM4HNvsnkVAS1hOMP+5kwsTpNp6NJ8y/bo3tHFKGjVlZiIC/1KNIGfXD4rnDq
         bY6sa2W5wsxsu18MwlwGgnAziiqq7sCjRguaF/RMmhCfLnski9fdZI6eBETi9xcywYu7
         aFbURNX7RuABxuyqXZuJdRPm3p0veZMHqirQ8X9mhSl8VlJaL3FRRWvhZ4AFNNVoIYCJ
         iBxMTainHDq/NxHB/WXp1zH5I7glaOaR7SkpSgUaJp3Tr4yLYuKvRg9aFO+1TwVmXmCL
         GFci37rnu8WqSZXSd1yRF6yHLbF9fRoWrYPf2u8dCerkFKKC/TMkfN+cUC3jBS9DYe4U
         fvzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797689423; x=1798294223;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jbA9FLNlwJVAEkjqw9Ck5QySC8Tj2nL5kLIWmh7wwcg=;
        b=QtghcPjbXAhI8dYpQAiwGT+HGj+vLiQuoELBPSC9YlJw0V5coOa1DWhKfv30bclBJ+
         b6x8V10B9LTbkWvX501se6ly7zxp0avCEtq5ixCgu/69uMDtqsHeHjGpeFzJoXVhDrGf
         GiPjCXwhqZJ9j9lVRSIQp34qfHe5ZTHxlmPh0NPK5fv2iHk8ov7Gyv3xdE6N/11brAYx
         lKU3vENc/n1ZIfamshNUKtOMs0/ibErSUpiCkrUL/msNIhf0Fcn43Jce6dEIJvnU4P4y
         3TsndeeoJjTkIqEofekWAmVFaQ4FqL54WpvPWE7iGktVxS8fLxNVJTRKmVAtvofRAwCV
         /+hw==
X-Forwarded-Encrypted: i=1; AL+hErHwARTipem++l6yUTlE0DlckCJq8TA1PIIPdeUxVYAYkFsgaebDvQgW+Z/4rN7nMyG62C+JJMhk@lists.linux.dev
X-Gm-Message-State: AB4q+uG65sD0IoRmotQREGSQSYeQjdgckWX6OtVLHYF7N81551GNsk1z
	OnMTWhtWGhlY9mS1uOh+VLDajuSxmolKwHY3zVqDrxQm34oyjrR7RhfWeFWE3/Qj/bHxYFctQXF
	SQAUb0LJUS4CLZDxGpxpT2rqqL+2S/C0=
X-Gm-Gg: AZFdTZeyfR+h3qjuNoRa0kLY5X83Pb+b9ktgGZDjvrtHQ5iNRGDABmzS3Edp14b8+XV
	dUIrbNiB87lA1BBW7cZ6EguYCLBZLfzLJ9KH3/V8yNEMKLoQtf/RHu1gHstwAGfy1I8F5SJm+QV
	UhFs92i7zB0ahAcM/0tNJFJl1PT8PQVIc9bk4cbZ93VPrHfW/zNdpqpcGkJJ78y5N9gGwZNMa+F
	gd5PZrW7D+UOck/fQjsSKEuRZm8pbtbJVSrQG7lgtSSdqS18Z4ntYDpT8q1Jw6bOVkZWvn6O/yX
	7V4IZQiicCfSnI/V0ngAvtFtn1J0cezCNOwW85lIIycso2toZfxqZbcC/+igFS5N/Dfn/vmdiX8
	mJGBcXFVWijl19oWXnD784vsRQmlI2BaX9+Rby4LIFigsaN14yf6iNw//xOWU+hVPIh3fOheLp0
	h/iV8SS+DVaiABuIvh81vI/8GF9TYTa4/HvnoKbiSfS0+opXZI5ppaly1h/nzg+vhvzd9YnkIHz
	I1neRXEMzq1sbO9XK9JesKoixnNA6L5+7VIF3dlNq63epIT2hbALAhGYSAHt/H1yFHnzhvqjA9q
	ZorbX/s/2BHC9+zP905c4zszwBFdDcDCeLU2khM9
X-Received: by 2002:a05:6512:6d1:b0:5c3:3a8b:9e9 with SMTP id
 2adb3069b0e04-5c580aaa3famr400657e87.4.1797689423110; Sat, 19 Dec 2026
 06:10:23 -0800 (PST)
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <6f87c233351595358fddba11d42171be464f0a65.1778309595.git.mchehab+huawei@kernel.org>
 <20261218231904.92344-1-ojeda@kernel.org> <20261219143723.1b5d49f6@foz.lan>
In-Reply-To: <20261219143723.1b5d49f6@foz.lan>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Sat, 19 Dec 2026 15:10:11 +0100
X-Gm-Features: Aa3M54pOaZKQtMqxlMf5XmjCNnfmoC3JgOkhpCdgMAzdKf-3r_Yd2U0gdQo78t4
Message-ID: <CANiq72=AkgJ9pO3cYSODAz-4uXhfzz1253jr5hsSfCXxP045-g@mail.gmail.com>
Subject: Re: [PATCH v3 08/13] docs: maintainers_include: add a filtering javascript
To: Mauro Carvalho Chehab <mchehab+huawei@kernel.org>
Cc: Miguel Ojeda <ojeda@kernel.org>, corbet@lwn.net, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, mchehab@kernel.org, 
	Randy Dunlap <rdunlap@infradead.org>, patches@lists.linux.dev, 
	rust-for-linux@vger.kernel.org, skhan@linuxfoundation.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 2:37=E2=80=AFPM Mauro Carvalho Chehab
<mchehab+huawei@kernel.org> wrote:
>
> Why are you replying today to a patch wrote back in May? You should proba=
bly
> just send this as a separate patch mentioning the previous commit.

Because I didn't know if the change here was intentional or not, so I
replied here and if it was an intentional change, then the patch
wouldn't matter (which is also why I marked it as RFC).

> Please ask it to generate a spartan concise description... Otherwise
> I'll need to ask my LLM to read it ;-)

We can definitely move the alternatives out below the `---` line, but
to clarify: I wanted to keep them in the email at least because it is
a bit subtle why the others do not work (it actually picked one of the
others first which didn't work well in certain cases; e.g. the other
renderers).

> Otherwise, adding a reference for each maintainer's entry makes sense to
> me. It used to be like that, so if this is now broken, it is likely a
> regression, so a fixes tag may make sense.

Since it seems it wasn't intentional, then indeed:

Fixes: 11bb115dd5b0 ("docs: maintainers_include: add a filtering javascript=
")

I guess Cc: stable doesn't matter much since probably there aren't
links out there to the anchors of stable docs, but up to you of
course.

Thanks!

Cheers,
Miguel
