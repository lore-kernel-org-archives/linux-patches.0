Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744413;
	b=y/42ZSMQbVNxx3kw1O4n6yRO7ClKMUvoHb09vanC/PYCAuWCzaU3oUMYPGI/+MetDHY8
	 3tHYWZHuUebkbvIn5alGsNEY6pCcBJuzIxQd6p4ViWYqKGWmnpl8EcoDgYcvea68uRlYK
	 5p39+tRSH6z3NJyRuuVrTtHyaStOsYGdPH+G1ls64FMCtr7sekOhZcY9+4QvcE+qW9+s/
	 uJh+uIMODbUzBC0uK2MmLX8bdHZYSzu/hwaX1di13KSZytsT9Mq2W00X2ZRvh8fjiAKb7
	 CKk14P3kwbfg9rNU212CufxmcFFOl8SfVtXSo87hHXPI/12cWcTSDJ4CD5EYpI2L4bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744413;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=1Ar2hAYt+foQdNqwQpQhmnB1N6uAN+3ykRnRI0qLoDk=;
	b=wHMruovwqsRIagp2HsEqgiQdjLQCVDfIMBLzt83ItVwoENnqoeZ0Y2K8VvQhekHqxmSR
	 CrjvEcODYF8NfW56hTp/kZTtafyzrd1e5qQqJeZUIPCvjzliaJ+fw4Qu3Cl6UPIyzqTor
	 7s0k3z4oWRACmsOAEKZsj6HP5rRu0YXaC0C+qKwa359AkmWBwCH/2H0WbokkOZ4V0wmln
	 jdbPIDt+bASkLUE42p0mEd2kVdkQ+rpfcYWrzaczrcl4eDnPhnOuhTu5oqPweT+r6iJQr
	 r7niTAPrm08m/om4ITCSViaI3nDZ8D3RaZdlNe8ZcB3LUdu6xibjQe+li9Q/ir2L5LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=CqkiWjto;
	arc=none smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 415DE606A32D
	for <patches@lists.linux.dev>; Tue,  8 Dec 2026 15:40:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 415DE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=CqkiWjto
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-55ade1de0b4so48477381cf.3
        for <patches@lists.linux.dev>; Tue, 08 Dec 2026 07:40:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796744412; x=1797349212; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1Ar2hAYt+foQdNqwQpQhmnB1N6uAN+3ykRnRI0qLoDk=;
        b=CqkiWjtorH2T7LKGcgoG5c+LKmNS0hjRTZtmJFXMoRvBlBCAVZ/Y3g/X9vaMZ4Dy9S
         YYx+UUrNKrTTRt9mreiweGW0fN3ldoIvJfTJWk0gDBXVwZkh2fYHSY110tSa6Sadpy+/
         3TPTy7qWpYDCfBh6xyaXDdQMaVzyQ56xIHdtwBFwq3BipkEDvj+wBfTJVBMA/CYGP1cC
         9UXeO4bxP6OplQg3CUMZZYUNh+4e1wmgmO9qIc2zm0HtkQIpOpYnnNDQlA2v10NJdauS
         tmUoyja5PFt2Gz7Ei7sNwNQuQsW4rPTbYlp4ZpDc0TpOwkb6hsRTMBNvqpXT/jGvXktM
         ZP1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796744412; x=1797349212;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1Ar2hAYt+foQdNqwQpQhmnB1N6uAN+3ykRnRI0qLoDk=;
        b=yHOqJAcac+hMLb6lyURGW5jwmQqA1x2XZrGRxSJ+BpoB9AO7QLQ2N5URjAjRU0TUkq
         kvxrxIhaL6AsMXVAOcM9CEuHN6PfFUJA5RI4J4YD8bYOLoYF12tzMxB6oZgJ0qVE2r+n
         1IC3xvn6yFScyiPd4tLi1z369pr7unlEmj0bvJLDBCb9E8MCLagBKMsb8uBRn2bc0rXV
         ot7hA0ilc/M0jVtpJkejB7NuD8Pv8ilenAnbsn01n/bM3BtS/p/SkHe8+Zx1XvVluI0a
         28Xpn3Btxd/gwQfWXWYw4f97OmQEdVNBu5hRoEIyacAXxIwQu/oIvFdEL8u31DMkK9pX
         1FJA==
X-Forwarded-Encrypted: i=1; AL+hErHF4SHpZltxVagU1ekaQFIzGXdC5o3zLUKmOxk8AfFwW0QHFTQ7Qwpnekydxp8+Y5HkBjZYaLcJ@lists.linux.dev
X-Gm-Message-State: APuU4Z9vR6sQ/sij3+GnG18R8SRCtWSF4vNj2ilNnpzOrlv+GFVhCgRu
	nNj26F/oNW7QtzfR3TITq+bmWfah+UvUYKTSI93tv+ym+vQkSvOD8HebFWnJ2Elryfc=
X-Gm-Gg: AZFdTZd/k08BfdyS7Ki/M9Wxakx1lFiy97OnBKls0b/PQcbyJSuMSXIVnCf96eZkiyW
	HotOdgpKPyjglWcUxWyCnuevltRqhCdMgrBAqOIq2jXuWcCiDEKkXmJZLcxMexD/y4Uh8tRE7WA
	tDAhh3cMVdsybWcajQdL8maz6V8VamwF23eerD6l29mKjOeS00lxLWBpIuFWh4rNnj6oYEXdUje
	oz/FtN/F2H4tddDLzYbl4TR4KJShwk9rkfeGEeruQCMACGc8RvWOcaddkJj8PptysG7/W9zhSD0
	YRmnM55sqFzh2QyvqCreOBCSbmTEDi4LBFZWpLySXfAcg8ov5aIZHy/n7o7G/HooaKb6tH66uA/
	kSzmQZHz7u0MUIAYX8BVUdLwzJJi5PlBE7rBnLoh6mYJWDf7kQv7zpD8WZsqpw40R/gKqntXr4x
	dyuCxc5Z1ujw+/Zk3xO52w+t5GP/7Jiagjk00Ywrmn7kwS/0SZO+euCrO1qyJqsNBko0u3IPqg5
	H3mHLaO+LkjjKgIqmLmk7l+ilW14iKuEKo3EM9S6QcAIh0GAwh2o35nEJbWDCfa3LirRu245lTu
	Hkaj5WnjeOWRUe8MNTZWVeRlNWDmcsoPRUwfCAd5SVIrAubVAOOsFl03IjfwIWGndUnpEElSXw5
	bDwSK4mui
X-Received: by 2002:a05:622a:2506:b0:536:65fb:fff5 with SMTP id d75a77b69052e-55e38da0144mr191589291cf.60.1796744412284;
        Tue, 08 Dec 2026 07:40:12 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e36649c3csm117285241cf.14.2026.12.08.07.40.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:40:11 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xaxIY-00000003wrN-2PzF;
	Tue, 08 Dec 2026 11:40:10 -0400
Date: Tue, 8 Dec 2026 11:40:10 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: "Reshetova, Elena" <elena.reshetova@intel.com>
Cc: Alexey Kardashevskiy <aik@amd.com>,
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	"linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>,
	Dan Williams <djbw@kernel.org>, Leon Romanovsky <leon@kernel.org>,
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
	"driver-core@lists.linux.dev" <driver-core@lists.linux.dev>,
	"linux-pci@vger.kernel.org" <linux-pci@vger.kernel.org>,
	"kvm@vger.kernel.org" <kvm@vger.kernel.org>,
	"patches@lists.linux.dev" <patches@lists.linux.dev>
Subject: Re: [PATCH v1 08/10] PCI/TSM: Add sysfs lock and unlock for
 guest-assigned devices
Message-ID: <20261208154010.GY1074888@ziepe.ca>
References: <yq5ao6bd9tb5.fsf@kernel.org>
 <DS4PPFA84FA90FCA130DC05201B99F39CE9E74E2@DS4PPFA84FA90FC.namprd11.prod.outlook.com>
 <20261201133245.GE1856591@ziepe.ca>
 <0a5cd563-bcc3-49df-aca5-9f0765990a45@amd.com>
 <20261207135024.GN1074888@ziepe.ca>
 <IA0PR11MB8302F3D11CD443B517AD8A4EE7562@IA0PR11MB8302.namprd11.prod.outlook.com>
 <20261208134037.GW1074888@ziepe.ca>
 <IA0PR11MB8302692E1DBE7F9A92462622E7562@IA0PR11MB8302.namprd11.prod.outlook.com>
 <20261208141330.GX1074888@ziepe.ca>
 <IA0PR11MB83027C97E2AC18BCE0201BD1E7562@IA0PR11MB8302.namprd11.prod.outlook.com>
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
In-Reply-To: <IA0PR11MB83027C97E2AC18BCE0201BD1E7562@IA0PR11MB8302.namprd11.prod.outlook.com>

On Tue, Dec 08, 2026 at 03:14:43PM +0000, Reshetova, Elena wrote:

> Guest can indicate to TSM directly when it requests a measurement
> collection, i.e. for example by inputting a nonce per TDI, aka
> TDG.TDI.WR.
> 
> Again, I think we are in agreement on what should happen and what
> properties it should have. I just dont want to rely on host/KVM to
> orchestrate this and complicate that part of code.

I'm not really understanding this flow.

At the end of the day the host needs *two* different ways to trigger
collection.

The nonce isn't really the important part, the nonce is fine to flow
through the host.

Jason
