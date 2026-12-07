Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796651427;
	b=tM+OckXgtEmAPExBprpvwxQ9QjwicqPyvoVESo8Ta2rA8fLjM/MLfH3poyFaWYScAplU
	 Kic2EJsR2ccJJv5a0qbudtZI8wNxuwIhoOBWr7fcZ+gTd28fB8f9kUPxWUvzoVWCS5UfH
	 bqgB8lwD+OCZFlEy0HZ2Wew2I78YaM8cBXZPxouc1E73q2eoehLpsvXJPj61eBW9F+Syn
	 iFxlVUne07l4X2eJ/6x7Hn/wOi3xw+drHfkdyi8dtQPauek2PP9ktnvniDNDTU55cna+v
	 23xdT7VK1PNscrejL2jV+0BmcW/SaolqI4NqEK9pdup+EzCdeHDUZVaMCzJ8dfPsqpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651427;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=h/zHezuKuZwHnpLOqsMcYv4LLjRH30W4081CcSXNOU8=;
	b=Sfut2gd5I/r0tOSJWYa6X+j+lTyQGlAi61EnZTeOo5tJpC3wgAkB2MafhIGXJA7im275
	 LOftyVs4cdSYBsr2juoFbrDV6O4FQ3erm2M+RvWPAWeVidpyq7WVC22VejlHk2rImUFEs
	 oC1ITD2gWPKfZEJugeKy/hVXk8cPOIilLX8PXkEEuvBL4XTKUsLeSAKTCL9JZPA4D8i62
	 c3ZuySTUAnxaqrYu2lJ3sfKqU/aOUiFP5xdQZ/xegvFXcbALUEhn9ple7KnoIZk+p0ax5
	 cd6zVNNHbg/Dhx6W2erHEaCB644EtAXIIxTpWhcZVCiQCnujmkv8eEHt2slJYlGJ3XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=YnHcjP+p;
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26E20606A31D
	for <patches@lists.linux.dev>; Mon,  7 Dec 2026 13:50:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26E20606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=YnHcjP+p
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-94961bfe1a0so220482285a.3
        for <patches@lists.linux.dev>; Mon, 07 Dec 2026 05:50:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796651426; x=1797256226; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=h/zHezuKuZwHnpLOqsMcYv4LLjRH30W4081CcSXNOU8=;
        b=YnHcjP+pXPqKdZAsStg07nVVOqAepwYIgNEyUCyz17dT81zu8/1zRGX5lU7Xv6lEt+
         WJ13zJMLW+W09mdqgYrQ3Rw5vq6sQGsWF2jZXAWBXo+eViyVVbtJKIW0quA40MOVPkR3
         c0RA4UyElsAO9jRZHfdNKKb/W/4tEj/qK4jtKyIvWYQiyiq7xCPV7ZyCA7nqUVf7UxDc
         sAyhGRPRAeJ9lj9PqQXQ4VH6w5F7/SF+9dVyOEpHICXW7TpsqQwYtABwY2oH/jmI1iCn
         igLKiRcv5tTh9wh3XorMrQlos4O0I5XWIuDLanDlj4pvlaDbMUUbi9brymPzgGMMsdHs
         NddA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796651426; x=1797256226;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h/zHezuKuZwHnpLOqsMcYv4LLjRH30W4081CcSXNOU8=;
        b=D6/+CmhkLvScY/WIjfwWdITEd5wIvyHDxRQye0XHkd1bi0zUO2yufRUonSV0blAv+O
         e+VkwtwNd2kRMf6+uTxEvCNhL2p3TxaSJ5lGjVrXLuncOt5gq/qqlO/98zxHtCox0Vbp
         5K6SIkPY8NGOkQ8OK5QobZKFn3MzH758wYA1dz+//lvjlhBeA1oC36E4ogc1HtauPG05
         U1MQb07PtFckLosNSbWE8K/tKBlaDJAh3AUEeZFbnk2dI5RBMXlg4qqclm+zAR0QqUyr
         D+RnC0ST/vCBC5pMEsdStuRZBHbcYf9IrstiNBeY/jtZR/tO7UkjeCC0SIMPHAipsZCh
         e0dg==
X-Forwarded-Encrypted: i=1; AL+hErGjelH0T12Im6E9gp0lx1ez5D7pYn06US1HmlerzpkEI3gXIW19pb2JWw97dP1gUGH4FW/tKYog@lists.linux.dev
X-Gm-Message-State: APuU4Z9ZVoxuiBaFRc9Me+x1yDBk8CZFq5O4HNK2puCzNPuAybtKAsVy
	NXSeL4e4WYi4kaWfeEK7wSDDlvXVONzn+EsCt/NZVgS+gveNNQ2jFz7vacQCGJflI6U=
X-Gm-Gg: AZFdTZetSrXwmqz5gvnQ6R4RhdrNRGkOAtMOimSYADSHz1U7X5F5A4r3XU73klsgiaY
	FbG0vytlvaZUCaJQMtkTX+wO/bdSzRxwaRqby+qBy6q2v7ko2lj2gpT/32GfHVRz1Ottonjj/qf
	k8uN7OrvGKAatvZBkTjxPejFxHtyLjBaGnXomML2Sb/11gCBgTc2CrQxfdn/EvC3VePhDJsea7m
	3qfB/7mb4c/LWGl7DpgdTRaQXNT+sMd8hiYEmFX/sqTIYLmkOa6xgQ3UTihvWXviqown2DDHOqq
	kVX8Lqn0C8f5Hy25MChpcraTsmZmn2hIwMLxMLNsp+dHYAG9ynyXBcq2pTJuVZrNq8WW+ws++eQ
	B+7v9XhoZ5Dp82bLYVplBHYb7fT4jumml2u+HVKoIb063dWhQpRZ1MxA/A9+tG1xlW0sRRaPQ0s
	Nu2fdS3JTwQN1Rrgc5AT60IO2QjR5ff8qBIWHXJXKDyZX3e03pprSUroXhTzxElrPCUSsp+1fSO
	6j8gfURIeGFH76cLFWNfHv/2InTV9HP2RXEbrjiPehwYqs6/R2csEaNDGkDrM7c/KdAYkdukhMr
	n00Ja6UHSiLq2W86mpMXiX/Ypg7AonMhpodvfZpgwuo/5MWYPguZjPkt2Q9dkHu/8m/NUMl6E9A
	H0QiNsQd0
X-Received: by 2002:a05:620a:1b8e:b0:949:7893:397d with SMTP id af79cd13be357-94a82793608mr1530777485a.23.1796651425976;
        Mon, 07 Dec 2026 05:50:25 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f4f627esm932861385a.33.2026.12.07.05.50.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:50:25 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xaZ6m-000000000h2-33C2;
	Mon, 07 Dec 2026 09:50:24 -0400
Date: Mon, 7 Dec 2026 09:50:24 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Alexey Kardashevskiy <aik@amd.com>
Cc: "Reshetova, Elena" <elena.reshetova@intel.com>,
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
Message-ID: <20261207135024.GN1074888@ziepe.ca>
References: <20261123083337.2731019-1-aneesh.kumar@kernel.org>
 <20261123083337.2731019-9-aneesh.kumar@kernel.org>
 <20261123152738.GF179082@ziepe.ca>
 <yq5ao6bd9tb5.fsf@kernel.org>
 <DS4PPFA84FA90FCA130DC05201B99F39CE9E74E2@DS4PPFA84FA90FC.namprd11.prod.outlook.com>
 <20261201133245.GE1856591@ziepe.ca>
 <0a5cd563-bcc3-49df-aca5-9f0765990a45@amd.com>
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
In-Reply-To: <0a5cd563-bcc3-49df-aca5-9f0765990a45@amd.com>

On Mon, Dec 07, 2026 at 03:52:34PM +1100, Alexey Kardashevskiy wrote:
> On 2/12/26 00:32, Jason Gunthorpe wrote:
> > On Mon, Nov 30, 2026 at 04:18:28PM +0000, Reshetova, Elena wrote:
> > 
> > > I have a question on this:
> > > "Independent host audit must not change guest-visible
> > > data; current CCA has no separate host-audit measurement operation."
> > > 
> > > TDX is the same, i.e. there is a single command on the host to collect
> > > measurements from the device with a supplied nonce
> > > (RMI_VDEV_GET_MEASUREMENTS in your case, TDH.SPDM.MNG
> > > (GET_MEASUREMENTS) in our case).
> > 
> > TDX is not quite the same, RMI_VDEV_GET_MEASUREMENTS requires a realm
> > to exist before you can even call it, so it is impossible for the host
> > to get measurements at all. This is obviously broken and ARM will fix
> > it.
> > 
> > TDX at least doesn't seem to have that limitation, but it does have
> > the issue that the TDH.SPDM.MNG always changes guest visible
> > information.
> > 
> > So the TSM driver must block the host from calling TDH.SPDM.MNG once
> > an iommufd vdevice exists, to prevent guest corruption. Intel should
> > correct this so they can have full host audit as well. I imagine this
> > will just be some simple ERRNO return.
> > 
> > AMD seems to be similar to Intel.
> 
> This "similar" confuses me. On AMD, the host calls the PSP for
> measurement for itself and for a guest (and there is an additional
> guest request for the digest), nonce is generated by whoever wants
> the measurements, I will need to take care of a race (because it is
> 2 requests to the PSP) but other that that - host + guest or 2
> guests - the measurements fetching works the same so existance of
> vdevice cannot be a blocker.
>
> So, a silly question: what is that exact guest visible information
> which corrupts the guest if the HV reads the measurements and
> changes that?

AMD has two messages to transfer the information.

The decrypted 'guest to host' operation to read the interface report
bytes itself.

The encrypted TIO_MSG_TDI_INFO which carries CERTS_DIGEST,
MEAS_DIGEST, INTERFACE_REPORT_DIGEST

You cannot allow any host operation under /dev/attestationX to modify
the three digests in TIO_MSG_TDI_INFO. It is the exact same issue TDX
has.

Given the guest can legally issue TIO_MSG_TDI_INFO at any time, there
is no locking way to fix this.

Since TIO_MSG_TDI_INFO can only be issued by a guest, you would enable
the blocking of /dev/attestationX when a vdevice is created, meaning a
guest is going to be using TDI_INFO and now the host is disallowed to
do any operations that mutate those digests.

The FW fix is trivial, just provide a bit to not update the digests
that the host can use.

Jason
