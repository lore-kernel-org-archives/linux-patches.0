Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797547272;
	b=cLHC+Xa/yTc1gcLn30hgWUdgiSZBj4NDwl/ILwaN2uNz6JbY9N+LnpxQE3RxAP3GepTH
	 04dTxX/KctkrHpoP1cnhDQZKhs5C6PIelFduWEGR6pB/q1Q2wgYAFjJ5/hELBL04AFonj
	 t9NK57ppwBfzQDjgAqiyqOmXSUrZdgeU2hjKuceRlD+6fY3A0BSz9qOa+JtjP0WwqF+E/
	 eKomJOyzhfbo6SEo3gae5vbuuVwUkUoE3h7M0VQ8mr5NuupcZxn09vgmBzfO1qn95kbWi
	 h4iEVlWcbK9AzCYOZeFdOYIp3RfA7rU9pXhOg4Dket49cQrAHLd6BAkrb0jNwfDFNtg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797547272;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=T63IZwhuTE+03XVqnqmnao7sKei1YWVoDmA0vOgEv+A=;
	b=ggPH+lS5CT9oRmdWTjzv91YCiyAIcTEE6UZLZkkaFpK9QPMsbZD+aoBQ6hghlvLujrJd
	 qK0X/SFkBQLu2y1uupd7Q3p7sycMHyGWjnkmNT1VBBA+6+Hz5V5QqTXdywlyBtnlaHTQ0
	 nXcnTB6ue7uLcckVzunaTlBS+HdKjtlrCuXx6GevZPgtS4Fey8ePToWA9T4XiPkirkzBV
	 VkLcAou//CyYr+bpuvFVDT0Tn1avlgpbnFaBgzIwHYSwesGEynT+ZTNMA6AfMD7AYtoRe
	 UhZTmpy9FBoi72PV+wqgBiaYcoKbcCZOPfsQylklnGnGPk0+K7TixTln89taPG9+d9g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YlI0cVuv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.53
Received: from mail-qv1-f53.google.com (mail-qv1-f53.google.com [209.85.219.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97765606A31D
	for <patches@lists.linux.dev>; Thu, 17 Dec 2026 22:41:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97765606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YlI0cVuv
Received: by mail-qv1-f53.google.com with SMTP id 6a1803df08f44-9243cfe7ea3so11133396d6.1
        for <patches@lists.linux.dev>; Thu, 17 Dec 2026 14:41:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797547270; cv=none;
        d=google.com; s=arc-20260327;
        b=n8q8+n5RBz+cpmworhKzPpJHf5lGBNmECEzhAenjhPmBiGsWywmfDrL1j2+LsAre9+
         /fYqYEjzA/Kn412pWq9vYl4S+I8T2OKcaFNlTPsU/De0nZjsw5Q+//mJMCnbl9G07GqS
         uQrdqyQ6/U0dOTqqg6Ib6PsHxxwev6Oy+UTTkIxkHfF4PmOFOV1rhxQ+AmMaZGMgNFJX
         sI6121N+lqBZRyvRCzGiNnSVYLUIkjkdLJUtFSZxFr4iaopiXhO7gx9oqGae/aGn7RPC
         LSqRc1QTqsEV3SgRS3CFLpRuoUw86staJ8Wuw9Fuf67pYp66RSLKinPyl6RxUkaHK7/e
         mXbQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=T63IZwhuTE+03XVqnqmnao7sKei1YWVoDmA0vOgEv+A=;
        fh=LFNQWhswBMc6Ek8RUsorlp2oasVIO6b2Z/gmWYhNylg=;
        b=AP2CgRa8cJtEgymJjE9pYY4hNqVUYrGn9WYWQ+CVkx5OdDRpg1fC683AZZ652VCcLJ
         GSzma6TNCN1Bjqxi+y7IGCNaMZ15IxSDnA3uE/LJCWhqOdAnxkJy2v0GX8YzU0+tTZlv
         kQrExllp2/zp1yUep5SXJ6PC7AOwkKAf7MNNvRKzlPD8GwxSvujHIoXgomjEQHASaMBm
         cwamy/4POuw4uR1IyYC4CoOg2wGlL72f8qAzidl+WooGjq7fQ57axZUO2A7u1+QYsWsE
         z/xN6nB2LC1fhX/c9hk1zFCDxjxphuuZZ2SAC3ixYNuPkIWHzyAYHbjCvwVIHnqmvzB6
         X56Q==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797547270; x=1798152070; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T63IZwhuTE+03XVqnqmnao7sKei1YWVoDmA0vOgEv+A=;
        b=YlI0cVuvOgDgINYXNFPpPmFjl/KcAXbBWWhHsWHeYINeIFNkX4dJN8r5BF9u+PSZpN
         06zBexC04Ox8sZGn+qJxSGpsrINiBrApfJsoN1AJym4sri53sCxrPVcOpunVQiDn2Rxs
         WGTTsbM0yFa9IpWFpttUhFJkCnljG2l+ydybBjS6U+Ls7wBlgOpOiAw+ppW9xBYLpXqM
         M2lgaxTo/pVP8+dez4Mdeaw5/JS1tz/uNChFW41ZwHxQzop18+RVwhaQyyRVHLAnffVV
         1o3XpQ3NFBvb7ONO68EqzI5XwVhLD0FWA5WarfPfM6Xrzj8DEth5XNSsh6XcT1FXDvXh
         X4pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797547270; x=1798152070;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=T63IZwhuTE+03XVqnqmnao7sKei1YWVoDmA0vOgEv+A=;
        b=1nnRD0qAulav25DnKdyLQFBE8VyXg2ls3qv7vu7eNmlo+l7X92Jzy7f2nk/MZ23f0B
         3XTy9Y/EZyxNWvsOD/2araWnfVglwlnD6RznVQ6yYld43+NBq1REJYLHiMp9h4DPlu+l
         tLCDEHLiBLifjN/DSEYoCsD/kH8oiV3y6n22BWLzZXL9PTa1PolYB8O5Cyt7BDS+sIkm
         w7lE6mZ9a0aDcOABtmcJUkix7qCRoSJLpSDnYQc/p8BfNBIFiBPpGUbvvpPTc5bcR1rK
         J4+o/ihCEpElzUlTU08/uC+YdZ9FDa/F0sbx67G3SDe9vujiLKfmTUgcTyu40lLT3z4j
         MMVA==
X-Forwarded-Encrypted: i=1; AL+hErE8dOx5yKehxQIQLBzWt/aEZQsErK3RrqlWjdCh47PRD2T12tW1+Gr8Ljpz2E+p8gi7k+wUBQt4@lists.linux.dev
X-Gm-Message-State: AB4q+uFhizZlneYbmlL0uy+iBTGC6VJWZ82Y7yVNPYpMgT3MXRkvIOkb
	csTn4m7WLQmUe678v8UtM3arN8doPtWyNIRiv9U4GhQztOe0Seh/eey/lvRaX05s2HiQW641yH0
	wKFG/ujIJkKNIJpA6vtbBWflcKLrzBA4Bz6tDnPhb
X-Gm-Gg: AZFdTZewyG4X6otawJm81FXsO9CgK01UnCi9bis9Zbt63O1EYy8DjXUr1dmPJTrjD4w
	Rtnf/o/m0PcDqI/bWydMDwrCTTQuhzHETpmvOCJdTT0tmRmPS3pMgu0xc990lWzMsxucenI5NNT
	lxA1qY0gYEs9fA8f91ArMir7K7NywDpMtXgwhcXlmc9pToqISuImWctXo79CU3B/lwIq3L+WVel
	QamOMaOf13UA+J0vMGFlTikg9YqaSeCgBVvg04KbdehqLSKMEj/7eRSezdtOfcF4+yJpKU1qlnl
	kn1BtdevmKq2oocsHQMZbDwe7cv33xjWr2CGO87PxYt6a4tyHjvjNXwiIlrB9YfCj1LESXoxDgu
	c+hSMWmaUXPwLVZniWeh4w0rHlFwB4bXU0KzSKOKJ6j1Xch/sXgzMot5MhqwiXcPv7Lmx7HAw75
	wDaT/VjeCFDA==
X-Received: by 2002:ad4:5ce7:0:b0:921:e1d5:9e51 with SMTP id
 6a1803df08f44-924533ace83mr70712336d6.55.1797547269732; Thu, 17 Dec 2026
 14:41:09 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 14:41:09 -0800
In-Reply-To: <20261216145334.798844693@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org> <20261216145334.798844693@linuxfoundation.org>
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: Gabriel Marin <gmx@google.com>
Date: Thu, 17 Dec 2026 14:41:09 -0800
X-Gm-Features: Aa3M54qhPWvIWEboDJv1Mr4oo7cfBdwx2W6HGIlCYAvrl87LySVJj8aZGcsZeJI
Message-ID: <CAJ6M-TnOvnnf3Nnw0PUzd+Lvd+ddAO_xDa9bSxWSnADfFZzrbA@mail.gmail.com>
Subject: Re: [PATCH 6.18 223/986] perf test: Add inject ASLR test
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: stable@vger.kernel.org, patches@lists.linux.dev, 
	Ian Rogers <irogers@google.com>, James Clark <james.clark@linaro.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, Ingo Molnar <mingo@redhat.com>, Jiri Olsa <jolsa@kernel.org>, 
	Namhyung Kim <namhyung@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
	Arnaldo Carvalho de Melo <acme@redhat.com>, Sasha Levin <sashal@kernel.org>
Content-Type: text/plain; charset="UTF-8"

Hi Greg,

Could you please drop 190c45463844 ("perf test: Add inject ASLR
test"), 5786fa53dc7a ("perf test: Skip failing 'perf test aslr' test
case"), and the tools/perf/tests/shell/inject_aslr.sh hunk of
a9aa5c5e40d9 ("perf test: Remove redundant shellcheck source paths")
from queue-6.18? Linux 6.18 doesn't have perf inject --aslr
(190c45463844 looks pulled in via Stable-dep-of 8e2287c5df74), and
perf test auto-runs all executable scripts under
tools/perf/tests/shell/, so keeping inject_aslr.sh will fail perf test
on 6.18-stable. I checked with Ian (CC'd) internally and he is fine
with me following up here.

Thanks,
Gabriel
