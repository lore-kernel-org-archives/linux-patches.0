Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796226942;
	b=jKu3zyKVv2ROyiLs0Ge71B77NfemOkibcP3xDDj1nLZaII7bosk2sQifuZ6Lko9IiybG
	 gdvz8NCpWW5oRGwXzx/QC/H+dVc75Ra6wHzgv+XrTQqdba5pK1j/Vi/7VU8Ci/wzPRjel
	 ZIxjaFLCoO9sGsfFS8QFdG78CQ8rNhsgpk3YaN0cbJQWaL9HDYfXP6tpRBs15res25W/j
	 lNb3oWb53m4+VIcoCVLsSr8blgro6AAxYBOPUOtQ43cm2dz6WRXKAWk53S2oGox3bKNKG
	 bPjgQAlpjm5jDeJOsSAOsefjH/RY4pHSYNZ4uMZOPCWPPngMVvWt3BHsVyF8F8gmG3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796226942;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=/P60rKwtYTGfrePOpYksp1p+1EDetYzPPs3Dph7JwY8=;
	b=Pomo2JsxFGyj/tjDfBGjk0yAyapKn2tvCetd39jmgLjjvgoVWI02DuZ1fC+LSzuVAh6X
	 qbixQAPYOYjroUvo+YSPbhELi9V6NVO3Hk9DmkhJ+APYWUk17UKmZ8WVKRcHW00s2OnQR
	 j67DNL15QW8y/qL1BWjLRzcfH4Jm6ZY+BW6+wIK4lGH2NwiEs6YbG1+9NofRDzAwAgYRo
	 MDTlOEdu4e0B2t31iwAuiavAVwGuHWpZPuSj6UEiqsmxQKrsbUq/ZzVF1PPaBu0+axKUY
	 oIGopwDGKbYVKy9m2AEmeNHl81FKby8XDvdM2Boh4N4vwnCsrRFjw9u5khNlLY9rV6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=IZYZ4jvK;
	arc=none smtp.remote-ip=209.85.219.52
Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com [209.85.219.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AA9C606A327
	for <patches@lists.linux.dev>; Wed,  2 Dec 2026 15:55:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AA9C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=IZYZ4jvK
Received: by mail-qv1-f52.google.com with SMTP id 6a1803df08f44-9212dac247aso129123216d6.1
        for <patches@lists.linux.dev>; Wed, 02 Dec 2026 07:55:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796226940; x=1796831740; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/P60rKwtYTGfrePOpYksp1p+1EDetYzPPs3Dph7JwY8=;
        b=IZYZ4jvKlsnGr3KGwBJzfl/IEv2IA7TxzwC76MOsH/Hwoys7i/pmxC6zkOtIeQuCnA
         NW9x8aOlR0OTqY6sH+s6+z7WjrE2c7QSkOGGobCcloJkhWn9mNdAO3fZSDNXzMRWwPIL
         mT9sPixvrQGa/M4q+Jw8ELjQMgVgUnNPSQSnmsgjjjp9zQmHB9csqk5YauLyCiBK8wBh
         OGHi26DKpl0GBdbdLXKM0u4hTEGdK/1tC6/W2sMNj7E6ClCIxlvJNXLcwp5WOW/U4epi
         7lGnh5BSNHqk9JCpNaDX9Fcn23kpKOo+z0KCC3IRcAhJAb2EaT8hYqI2waWmdLfP1Svr
         DAiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796226940; x=1796831740;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/P60rKwtYTGfrePOpYksp1p+1EDetYzPPs3Dph7JwY8=;
        b=Mj0n5iZdc3YVB+0pI11p11uLrO/TA/J4hwyq3LHgpUOOYw/QnzVj+j0ZrS+8C34Flp
         qGDQuR6IHlnOnWSHAF4q8ReDIZC0QEL1Y0gnSOUIhkincaXn9j3+E87ECtl3PTOhjKLb
         0eqjyxdYb5Ycd3vazeHeRWWDCFF2IZML2eL8awy9BUJ0jFBgudBWG3PQshQcPZIEih6O
         ZZ/ZZz1omN4EvfNTeDbZGdqTK8f4j4AUFFllmxuvw686vE55sxxaTBODXbwqamHyzRSC
         B2X3u+8webYYjeIY3jGyAnsWbEPsNEPyi4DJw7MEPQ1gzq8KlOyDlkZNOnOwd/vyghMz
         wyYA==
X-Forwarded-Encrypted: i=1; AL+hErGuSNUkLhxgHjjCCpxSRZDsZzAG0USAbhWax+sFAauyNBGPL866QBAk7Hc+ul4jCPw5LqADrq1h@lists.linux.dev
X-Gm-Message-State: APuU4Z9NaMCl6i1t2348/J82tu2BHq3Lnex+b8HRM8xmay8t2oU/Cpe8
	Kv0BTWLIER+LVXHOQ7oijg0uJUN5Rn61fLneKrMJA3hqYB6ivbkYFA+JdammuEpRxJU=
X-Gm-Gg: AZFdTZe+9C7M4q85yR2VUoMXXf1OLxCI4ApWafVLTOrIM7Hjfd6M+u7Td09/Pk9kECV
	G7FRSAP+u5AtlxJYSvjwPgiV1M+oXOPJjc5oJuuHVGAih0bg60CQZOIu1fAhT1Fxparir4SEyTK
	l0fwGZNFwJ6mSQjCfMI3LXTNqiSXAaT87D1RtpAlprKgzr7YzmccRnOng/y763nMI4HVPnxEJ04
	ztT3GUjr/FenC3Jxlh/xyc0DmJXLaA/1KSUKXhjnLi4HgA+EK6kqc0WzkYQMCkyFq49Fi1PvF3E
	P2VXjui2VkzD/RCyC93bYrEcdFEg7TFoLN0ewNPWl0lrYNRlHX22Kf210WnYKpCHMkUjixS5C3C
	FRzs0LwwlNYwiHrP3LLmOxWpCh0MfT4ErOeWzbfPX9vPrgNiBc1X2paIJsXFTG/Y4WPvAgfK689
	h0eFQ1xhbE5gWkJNgsH5TwBbtYkh+QXwW1WhKk6MbNVz8SuQOMU3sAoOyCGTQ599irsSlDpTcZO
	n38JkZG1nckHpKeNTVfuBg8Vl+/XhlZjPc3yuf0j8XqpsAeFSns1xYwNdNcu9s3xpM2/PaqOb+A
	CYvN
X-Received: by 2002:a05:6214:3216:b0:921:1042:c47b with SMTP id 6a1803df08f44-9213496c230mr827666736d6.1.1796226939986;
        Wed, 02 Dec 2026 07:55:39 -0800 (PST)
Received: from ziepe.ca ([142.177.118.84])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921349b456csm358415596d6.13.2026.12.02.07.55.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 07:55:39 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xYmgE-00000003wPA-4BIW;
	Wed, 02 Dec 2026 11:55:39 -0400
Date: Wed, 2 Dec 2026 11:55:38 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Alexey Kardashevskiy <aik@amd.com>
Cc: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	linux-coco@lists.linux.dev, Dan Williams <djbw@kernel.org>,
	Leon Romanovsky <leon@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Jonathan Cameron <jonathan.cameron@huawei.com>,
	Xu Yilun <yilun.xu@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Steven Price <steven.price@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Lukas Wunner <lukas@wunner.de>, Ashish Kalra <ashish.kalra@amd.com>,
	Tom Lendacky <thomas.lendacky@amd.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	driver-core@lists.linux.dev, linux-pci@vger.kernel.org,
	kvm@vger.kernel.org, patches@lists.linux.dev,
	Dan Williams <dan.j.williams@intel.com>
Subject: Re: [PATCH v1 01/10] PCI/TSM: Report active IDE streams per host
 bridge
Message-ID: <20261202155538.GB919023@ziepe.ca>
References: <20261123083337.2731019-1-aneesh.kumar@kernel.org>
 <20261123083337.2731019-2-aneesh.kumar@kernel.org>
 <f377271d-353f-4c8e-94d5-98159a66ab28@amd.com>
 <20261124024842.GB9566@ziepe.ca>
 <yq5azeux9xxm.fsf@kernel.org>
 <1266b093-68e6-4b0f-82c7-0ba624c84189@amd.com>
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
In-Reply-To: <1266b093-68e6-4b0f-82c7-0ba624c84189@amd.com>

On Wed, Dec 02, 2026 at 04:39:54PM +1100, Alexey Kardashevskiy wrote:
> should be enough to get the picture of streams. I have a silly script for that:
> 
> https://github.com/AMDESE/linux-kvm/commit/d2f2e4780b427222003c9b6d4ec2772a53bef87e
> 
> So the sysfs is cure but not necessary and I'd think ctlv will
> report some of that at some point later on. Thanks,

Streams are a complicated thing overall, I don't know exactly what we
will do eventually.

A chardev thing to manage them is a possibility I guess, but I don't
have a good idea what it would look like right now.

Lets get through the basic spdm flows before we tackle more :(

Jason
