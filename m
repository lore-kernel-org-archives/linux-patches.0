Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798108694;
	b=ZkOQBLw30VRuzaWFhhODYfs8ECzRI+OgapjwuA2WTR12pnpk8IZDv+YjjxtTYqgaT1e1
	 QedNTdjjPn6OuN90AcPXowjgrQu3b4wMkt5psQquw52S8B3WKKEwLs6YHUv/5uyoeomra
	 b+58ijgcCdZbnfWD6UEkkrIg2GcoCVtBaaaWtw1CrR9QCP4CW4kWhNnjFWT+OWUZ8MmZ1
	 t/cUB9CSVr1ETnYTgVPCvFSUY7a3oKMIlNDbeyUVm8Rd0GSqst4vPQQqSyWjLVD3hSBRd
	 auL8rU46/eu7IdPeBxA9fFm60KIDvbFKr0TuyhngOQ/A/ApefJfXRt6aI1QXdwWOlZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798108694;
	h=Received:DKIM-Signature:X-Mailer:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:MIME-Version:Content-Type;
	bh=hT/pJoVxvzJLPDWWG3PxfM9mrd0Uwbgig/yCGZMjgdE=;
	b=d7lRAriTGWkcrTjZr8vU7IdCkB7b92SE1pAKG5A1f9ZfW77iRoF68BHB2dL8xOuPW+nH
	 Wi6yoycVKaimJHHouNfh0QQzNMjvyUSH5Usnm3zPs72yip6FDH8c19BwRCAxnrkLfqkLg
	 BbyYJ/aN+sjxK32zs1B8C0IaLa1ko5EhdeGHFMnaAY36rXVWV7261pIDUawmcKx17SW1W
	 Qb5D8u2U6Q0ck0o7pU6GyaR0M/z6W5f4atFjdZ0U8i6JxtioG7IGTgsKQc+lKaV08zaD3
	 SewU4kKSPD2+RjHK7vkOWmgrvt4RWUVj4OC5DOVSDSdDTcq+13b/YnHlJPrylgutJyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="FND/gWuA";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16563606A31A;
	Thu, 24 Dec 2026 10:38:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FND/gWuA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 676691F000D9;
	Thu, 24 Dec 2026 10:38:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798108693;
	bh=hT/pJoVxvzJLPDWWG3PxfM9mrd0Uwbgig/yCGZMjgdE=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=FND/gWuAa03Ghsgz/wxOA+hX9Dbd21Oges3NG46ifOwjWr6GPNCda9BUmnnYE0w3d
	 jPEvJkBTs/SWranmEa6/M5cWYxJMy02fO16nvvRO7r3MZYb8WpaC109tTngtNT30aN
	 rE2Yg4rGdAMMvoNu5W8BueTXLe8eu60dIk35yx93u03agbF/rULM318TnXAsVWhclE
	 euAqwhfjNJk/A6cgyTEXqXFYi6WmXP3K99+2Yj75+LK9PTfsUoWXQVLVwNTL4pfY2N
	 mcBbMKTBm3fnXQzdjnmY0hXEGcMpLWHgxVe4C9GoBVzwvTeUwsxv1gF/aiDfZa6lkB
	 vYgowCDNIH1NA==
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
In-Reply-To: <cb42aae9-86e5-4b51-9e3f-1dd65dc94f1a@amd.com>
References: <20261123083337.2731019-1-aneesh.kumar@kernel.org>
 <20261123083337.2731019-9-aneesh.kumar@kernel.org>
 <20261123152738.GF179082@ziepe.ca>
 <7994ee73-84b6-49b2-9ec1-9693dff84dfc@amd.com>
 <yq5amrpv437f.fsf@kernel.org>
 <cb42aae9-86e5-4b51-9e3f-1dd65dc94f1a@amd.com>
Date: Thu, 24 Dec 2026 16:08:04 +0530
Message-ID: <yq5a5wwj3qwj.fsf@kernel.org>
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

> On 24/12/26 17:12, Aneesh Kumar K.V wrote:
>> Alexey Kardashevskiy <aik@amd.com> writes:
>> 
>>> On 24/11/26 02:27, Jason Gunthorpe wrote:
>>>> On Mon, Nov 23, 2026 at 02:03:35PM +0530, Aneesh Kumar K.V (Arm) wrote:
>>>>> A confidential guest needs to lock a PCI device before collecting and
>>>>> verifying evidence about it. Userspace also needs a way to unlock the
>>>>> device after use or when verification fails.
>>>>>
>>>>> Add tsm/lock and tsm/unlock sysfs attributes for TSM drivers
>>>>> implementing devsec_ops. Writing a TSM device name to tsm/lock calls its
>>>>> lock callback. Unlock calls the matching driver's unlock callback
>>>>
>>>> I thought we agreed not to do this in sysfs as we worked through the
>>>> SPDM stuff?
>>>
>>> About this one. I am looking for a place to report the current TDI state, in both host and guest.
>>>
>>> sysfs? We are moving away from that.
>>>
>>> ctlv? What would the ctlv call look like? Unlike evidence-get, I want
>>> that to trigger a request to the device to know the actual status.
>>>
>> 
>> 
>> Below is the SPDM state changes with my series on the host and guest.
>> After each operation, I query the state using:
>
>> 
>> ./ctlvctl/ctlvctl --spec-dir=./ctlvctl/specs --output-json exec attestation/attestation0 spdm-get
>> 
>
>
> It is not the live device state from GET_DEVICE_INTERFACE_STATE, it is
> what ctlv managed to do but a malicious HV could tell the PSP to
> bind/unbind/whatever, bypassing ctlv. Say, how to make spdm-get notice
> the device is in the ERROR state right now? Thanks,
>

We can map the device state to spdm-state. The spdm-get command
invokes the CCA-specific attestation callback, which could query the
device state and return the corresponding spdm-state value.

I have something like:

int ctlv_attestation_spdm_spdm_get_action(struct ctlv *ctlv,
		struct ctlv_op_ctx *ctx, const struct ctlv_cursor *request,
		struct ctlv_cursor *reply)
{
	struct attestation_spdm *spdm = spdm_from_ctlv(ctlv);
	unsigned int state = spdm->state;
	int ret;

	lockdep_assert_held(&spdm->att.lock);

	if (spdm->has_device_session_id && spdm->state != SPDM_FAILED &&
	    spdm->ops->get_state) {
		ret = spdm->ops->get_state(spdm, &state);
		if (ret)
			return ret;

		if (spdm_session_invalidated(state)) {
			attestation_spdm_data_clear(&spdm->data);
			spdm->has_device_session_id = false;
		}

		spdm->state = state;
	}

	return spdm_connection_put(spdm, reply,
				   CTLV_ATTESTATION_SPDM_T_SPDM_GET_SPDM);
}

-aneesh
