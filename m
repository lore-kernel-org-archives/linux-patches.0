Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796983348;
	b=p3dMjS+I+wiPlwGbIh9j8SWaqKGwc9RjbkdT3HORciFOx6u60Ng4upRq0C2LUpoWewrc
	 QaRCVDWNKPRX2IebAz44/vad9unVqKXjGrFYTo/yiHWuzDFnhSVrJN3pAcUZBSfhKs3N9
	 8WLylh7/unKSF5qccE/E5W4q3ovnP6NuJJPLxqn4eyGQBy7mIYyHWVz+EesXQOTNfAsvj
	 FRL+IJk3LIQrRxf+jVpG8wkRfUNSnyPiAMzX9DII82WNvA2r/68lm4cVD4rlsoV6C277V
	 x5IujlkZGFb31Jfs04gcUtNQVdA/9m+gLQlp5PrHajvbFSZzoBQ/ADvDKeWT/+xHWPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796983348;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:Autocrypt:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=UAAFGvSFIjW51TFDvAWpvQtINS7Is0bficGqlVCTH1Y=;
	b=ePLxm+OYU9ZH2jntgDD9cSoXX19iCEy9aP1pNJW4kAZYpeRjoMV9FJDns58pG0Li1mEA
	 UV/mXrXLmBHYUc0S/6U0RCTp7mrPN5BFVnsFztFLuH++e8pQXFHfpYt3kb3wScVdoq94+
	 Qj1KuufoisJEq5ASMkDa5VeyWUO858fiK5H5KW9wrfKcR9SsQUpwDcDo9nJkygty9XPkB
	 DMB1J1XBo93P19KW1V8A6894+dbLArsqV9UstWN5a3GvUFvkl1ohXUsjECbw/Dnqt30Ad
	 vCUzR2ZKLUJnMhctlrKUkAW3md1a14Ayoe9lVEmyzucUgNrfsn9qQBqbPoRc0/JU93Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GLCvHxkJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97080606A31A;
	Fri, 11 Dec 2026 10:02:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GLCvHxkJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5EA381F0092B;
	Fri, 11 Dec 2026 10:02:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796983348;
	bh=UAAFGvSFIjW51TFDvAWpvQtINS7Is0bficGqlVCTH1Y=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=GLCvHxkJHutp7Ws4dFd4P0jIiY58oJk/yZeB3iDHfkw1l4ffaQMwgDZf9ysba7zBa
	 SN/CPwLcJ4Pt9ZGZICZOsXe/0TCqpEKSKiSCaQhRLkL9QJFJaSJox7lx/E/JccVDFv
	 xa1Yq0TIoIgXCwusxHcUrb3RIa/lYROTmwhRHtLs9dx3VSGO/dmeeoYRmMQiGcgXPV
	 jtmV8PAw/AHYL0HQDDsXqiRE2fzaUyYMzmsIpKh8Sc4kZAjAt2BMGH+q/S4bokKu2w
	 Pd1BdcNJJAYmHkShrP/mNsXZLxW8XTKgdPjRV9zrxZzk46et3tcIdAZUPps5btXnvO
	 m1TnUvS8swxog==
Message-ID: <60c5a716-a1c8-4982-9559-4f3ab671d5bf@kernel.org>
Date: Fri, 11 Dec 2026 11:02:22 +0100
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird Beta
Subject: Re: [PATCH 6.18 336/588] virtio_ring: use shadow flags when detaching
 split descriptors
Content-Language: fr
To: Francesco Dolcini <francesco@dolcini.it>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Sasha Levin <sashal@kernel.org>
Cc: stable@vger.kernel.org, patches@lists.linux.dev,
 "Michael S. Tsirkin" <mst@redhat.com>,
 sungbyeongchan <tjdqudcks0424@naver.com>
References: <20261210134031.977578958@linuxfoundation.org>
 <20261210134040.633329701@linuxfoundation.org>
 <20261211073351.GA13118@francesco-nb>
From: Matthieu Baerts <matttbe@kernel.org>
Autocrypt: addr=matttbe@kernel.org; keydata=
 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
 lzVbFe7fduHbABmYz9cefQpO7wDE/Q==
Organization: NGI0 Core
In-Reply-To: <20261211073351.GA13118@francesco-nb>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Francesco, Greg, Sasha,

On 11/12/2026 08:33, Francesco Dolcini wrote:
> Hello Greg, Sasha,
> 
> On Thu, Dec 10, 2026 at 02:36:48PM +0100, Greg Kroah-Hartman wrote:
>> 6.18-stable review patch.  If anyone has any objections, please let me know.
>>
>> ------------------
>>
>> From: sungbyeongchan <tjdqudcks0424@naver.com>
>>
>> [ Upstream commit e498eb93f961db1a1dfdabd373500f0d4019c9a4 ]
>>
>> Split virtqueues save descriptor flags and next indexes in desc_extra
>> before publishing descriptors to the device. The detach path uses the
>> shadow next index, but decides whether to continue by rereading the NEXT
>> flag from the shared descriptor.
>>
>> Use the shadow flags for the continuation decision as well. This keeps
>> all detach metadata in the same driver-owned snapshot and avoids an
>> unnecessary shared-ring read.
>>
>> Fixes: 72b5e8958738 ("virtio-ring: store DMA metadata in desc_extra for split virtqueue")
>> Acked-by: Michael S. Tsirkin <mst@redhat.com>
>> Assisted-by: LLM
>> Signed-off-by: sungbyeongchan <tjdqudcks0424@naver.com>
>> Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
>> Message-ID: <20261008050423.32221-1-tjdqudcks0424@naver.com>
>> Signed-off-by: Sasha Levin <sashal@kernel.org>
> 
> 
> Please drop this one again, together with 334/588 and 335/588.
> 
> These are the same three patches that were dropped from 6.18.66 [1][2][3][4],
> 6.18 still lacks 03f05c4eeb7b ("virtio_ring: determine descriptor flags
> at one time").
> 
> 6.18.68-rc1 fails on all the TI AM62 boards that booted it in our CI,
> same as 6.18.66-rc2.
> The rpmsg channels with the R5F are never created and the boards end up
> with hung tasks:
> 
> [   10.986704] virtio_rpmsg_bus virtio0: rpmsg host is online
> [   20.508697] rtc-ds1307 0-0032: write error -110
> [   21.532672] rtc-ds1307 0-0032: read error -110
> ...
> [  362.974700] wm8904 1-001a: ASoC error (-110): at snd_soc_component_update_bits() on wm8904.1-001a for register: [0x0000005a]
> [  363.486709] INFO: task kworker/1:5:56 blocked for more than 120 seconds.
> [  363.500351]       Not tainted 6.18.68-rc1-8.2-devel #1

Thank you for your email!

I confirm that these patches are still causing issues on my side as well:

https://github.com/multipath-tcp/mptcp_net-next/actions/runs/48677181741/job/149618243483#step:9:6310

Cheers,
Matt
-- 
Sponsored by the NGI0 Core fund.

