Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798092749;
	b=GRdDh1sJXiGdGb8qdQ8zbvuHBfMiJXp0THGedDuFYBOz/cEDiHjmi0XcsSMZO+yJb353
	 t5+xhNAgs61ONShQCinSAT/XXXxpLJkZ09kxxIYCVY1hamqIZ79xxSTrSE1czoqEfD0q/
	 xbYeUk32vMSK0aIE9PlrkKn2eY8erCALRqy6DM58u3g+fMjRJ5/baTHXyKptoBjqDE3LM
	 kmWPnDdrcjL9ef6ijgu8W+Sg7ND+DqJpM7KKO8sREejPBRlQtLT2KfhXKoyh1chsac+LK
	 semoc243sCYt2AjWnJNMWGnuuhu3xzjJaPOdvCawJzor2UaG6l0OwvlddjPRM7uTRRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798092749;
	h=Received:DKIM-Signature:X-Mailer:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:MIME-Version:Content-Type;
	bh=Igc23p/ssBOJN3kh8Oqwcds4D8D1Tb+DS8mGe5GWlus=;
	b=coIb7lHUMwo8GhNZQdXB69x8g795nMhD3cSPNOCyI2QR6mJdHpE3QEP1mjHGUFWyB4H1
	 a3GSfog7+FkIUFuu5uEPmqgyqMzIY6ruxPFAT/AbMQ0jP9TBgHZIA4urNoWUAFR20ndv/
	 j0H3p8/nVSD1tbeB7XkShVk9XCAxkuvHTbgZ3bU4kvb2Lkhxxzj8kD9URBGaOa5cAPplO
	 tdf78wrOt6F4zAcA3f+qHS2FVNcHVDiVXVkktNqxY1JXxW1Gd4AedSNMUkzJ6X+BE29N9
	 LeyH0hSPg2FDq0E6qEw+Kns06zhubfOGmQmTaQ//qdWTkBg9wRUCRqayCmsZX48QSKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aUjTaBFt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77978606A31A;
	Thu, 24 Dec 2026 06:12:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aUjTaBFt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B9CB01F000DA;
	Thu, 24 Dec 2026 06:12:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798092749;
	bh=Igc23p/ssBOJN3kh8Oqwcds4D8D1Tb+DS8mGe5GWlus=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=aUjTaBFtKU60y9Z1dpFf1UiyblP9Ai2tnnPIOGgG/12dR1gCkpW1dIQfSvp1uR9CU
	 W+lBiWgP5YkSYkGBDbugJRwz6LBnx4ZtnZ11ecpupIjbGYLk7EVJX4/5n6Fd/ApvSh
	 EbROhvRnSM1f9t4b41L++ogz8bihWFm2lLkMms8t5EbSURA1/HRVIqZV4IQexSw7TW
	 vZiCvd7Rcg1+hP0ijAMFjEDupF0SUCT77uU726KGpqKtlDTyuxyTLNVsQ4YFgPyfFO
	 zw2QtV0Bt4N3RNhs0iQyc4ttD2ijOK9yzNJAgQlnEmRWRH6UdknkIrIKY4eq8nOHCd
	 gdBWkdfwz3hTw==
X-Mailer: emacs 31.1 (via feedmail 11-beta-1 I)
From: Aneesh Kumar K.V <aneesh.kumar@kernel.org>
To: Alexey Kardashevskiy <aik@amd.com>,
	Jason Gunthorpe <jgg@ziepe.ca>
Cc: linux-coco@lists.linux.dev, Dan Williams <djbw@kernel.org>,
	Leon Romanovsky <leon@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Jonathan Cameron <jonathan.cameron@huawei.com>,
	Xu Yilun <yilun.xu@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Steven Price <steven.price@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Lukas Wunner <lukas@wunner.de>,
	Ashish Kalra <ashish.kalra@amd.com>,
	Tom Lendacky <thomas.lendacky@amd.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	driver-core@lists.linux.dev, linux-pci@vger.kernel.org,
	kvm@vger.kernel.org, patches@lists.linux.dev,
	Jiri Pirko <jiri@nvidia.com>
Subject: Re: [PATCH v1 08/10] PCI/TSM: Add sysfs lock and unlock for
 guest-assigned devices
In-Reply-To: <7994ee73-84b6-49b2-9ec1-9693dff84dfc@amd.com>
References: <20261123083337.2731019-1-aneesh.kumar@kernel.org>
 <20261123083337.2731019-9-aneesh.kumar@kernel.org>
 <20261123152738.GF179082@ziepe.ca>
 <7994ee73-84b6-49b2-9ec1-9693dff84dfc@amd.com>
Date: Thu, 24 Dec 2026 11:42:20 +0530
Message-ID: <yq5amrpv437f.fsf@kernel.org>
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Alexey Kardashevskiy <aik@amd.com> writes:

> On 24/11/26 02:27, Jason Gunthorpe wrote:
>> On Mon, Nov 23, 2026 at 02:03:35PM +0530, Aneesh Kumar K.V (Arm) wrote:
>>> A confidential guest needs to lock a PCI device before collecting and
>>> verifying evidence about it. Userspace also needs a way to unlock the
>>> device after use or when verification fails.
>>>
>>> Add tsm/lock and tsm/unlock sysfs attributes for TSM drivers
>>> implementing devsec_ops. Writing a TSM device name to tsm/lock calls its
>>> lock callback. Unlock calls the matching driver's unlock callback
>> 
>> I thought we agreed not to do this in sysfs as we worked through the
>> SPDM stuff?
>
> About this one. I am looking for a place to report the current TDI state, in both host and guest.
>
> sysfs? We are moving away from that.
>
> ctlv? What would the ctlv call look like? Unlike evidence-get, I want
> that to trigger a request to the device to know the actual status.
>


Below is the SPDM state changes with my series on the host and guest.
After each operation, I query the state using:

./ctlvctl/ctlvctl --spec-dir=./ctlvctl/specs --output-json exec attestation/attestation0 spdm-get

Host
----

After spdm-start, the state is "prepared":

{
  "device": "attestation0",
  "op": "spdm-get",
  "generation": 0,
  "fragments": 1,
  "reply": {
    "spdm-get spdm": {
      "spdm-state.device-session-id": 1,
      "spdm-state.state": "prepared",
      "spdm-state.available-certificates": 0,
      "spdm-state.transcript-entries": 0
    }
  }
}

After spdm-authenticate, the state is "authenticated":

{
  "device": "attestation0",
  "op": "spdm-get",
  "generation": 0,
  "fragments": 1,
  "reply": {
    "spdm-get spdm": {
      "spdm-state.device-session-id": 1,
      "spdm-state.state": "authenticated",
      "spdm-state.selected-slot": 0,
      "spdm-state.available-certificates": 1,
      "spdm-state.transcript-entries": 6
    }
  }
}

After evidence-accept, the state is "accepted":

{
  "device": "attestation0",
  "op": "spdm-get",
  "generation": 0,
  "fragments": 1,
  "reply": {
    "spdm-get spdm": {
      "spdm-state.device-session-id": 1,
      "spdm-state.state": "accepted",
      "spdm-state.selected-slot": 0,
      "spdm-state.available-certificates": 1,
      "spdm-state.transcript-entries": 6
    }
  }
}

Guest
-----

After spdm-start, the state is "locked":

{
  "device": "attestation0",
  "op": "spdm-get",
  "generation": 0,
  "fragments": 1,
  "reply": {
    "spdm-get spdm": {
      "spdm-state.device-session-id": 5756239559905539912,
      "spdm-state.state": "locked",
      "spdm-state.selected-slot": 0,
      "spdm-state.available-certificates": 1,
      "spdm-state.transcript-entries": 0
    }
  }
}

After evidence-accept, the state is "accepted":

{
  "device": "attestation0",
  "op": "spdm-get",
  "generation": 0,
  "fragments": 1,
  "reply": {
    "spdm-get spdm": {
      "spdm-state.device-session-id": 5756239559905539912,
      "spdm-state.state": "accepted",
      "spdm-state.selected-slot": 0,
      "spdm-state.available-certificates": 1,
      "spdm-state.transcript-entries": 0
    }
  }
}



