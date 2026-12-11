Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985615;
	b=0OLZP9XaUX8bd2ZVOo9tzei9szhq1REWtNj497zicrYe4jFRMdI+EecfcsFXTLS2Igt7
	 ZHB6kWh4QAsviPBTYjK5+0Mvbjwjyed/wIX0colVySMbIosbqm7Z+yN6bkHLAi2xMkcUR
	 pIZd+eJy1F8OeqG1rRA11sYAc+Hqc3Keoh5PMuIGT7gAdTTn38JsDG+LBT/sdo7rX+GV9
	 Sdc1lLJ1lntpKlxKoFuww9kC/WrvVxFjgUd6yerN9g5zi/CfxD9awSu6lMgLNO4zriW6K
	 uCpt/VoRr4p42dMKskOt/BUE4Km/sVS8ZxAjLVT3+gvRg7i5oF4mrMDz5Z0IS8uZqkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985615;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=R3RKQfF2Gj1be5CkawLm5Ki6x7QW0E8466DG44u/c1M=;
	b=QcOLwe4BsREIiE9aDSF8wPQ5FdsVVLkjQ2K2C8tqRAJDC6JB6haPSIHhxBVyIBKjB8NV
	 H8PWP7LKRehRxMredh6kQ9hSw8RXr+/Mx0j6DLvUdsOTHAAh3Hd2j8NvUQj7s3XdKu5sz
	 lxGGnj3yGLpSwsBd8U2UxXPtwI7VJ667bZ3FzVWDu7f34+IvVIWTeTxEQGweWyvosBPJp
	 IRjmRooZf16Yii67LEnimugu7ljMCsPbpGdNamdbSE6nB7lUT7Yj6iBWoRGQIB1TAKyQP
	 ZMIuzRMO6Jaan07Felsx4rajzyDFHytJ+WrPImQ5D4h9hndXWX7dSsdFvkhXkWVBPIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PRGZAKPL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB06D606A31A;
	Fri, 11 Dec 2026 10:40:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PRGZAKPL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E84D71F0092B;
	Fri, 11 Dec 2026 10:40:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796985614;
	bh=R3RKQfF2Gj1be5CkawLm5Ki6x7QW0E8466DG44u/c1M=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=PRGZAKPLVw8g8P2Cx4tYM4OvY4ns42ErGp03VsG58JpkE9EibIC2GZLXYfhXS4Lqd
	 G6WbtFS64aiGtkI24m5vqEO4Grqk8b+L6fzsSBnLbgEglvG2+e897AuM0xitnkdhiM
	 FCBcF9IKJzMBCF95ZdV1yf7gpNMBLqpwaPGAaU/s=
Date: Fri, 11 Dec 2026 11:40:11 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Matthieu Baerts <matttbe@kernel.org>
Cc: Francesco Dolcini <francesco@dolcini.it>,
	Sasha Levin <sashal@kernel.org>, stable@vger.kernel.org,
	patches@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>,
	sungbyeongchan <tjdqudcks0424@naver.com>
Subject: Re: [PATCH 6.18 336/588] virtio_ring: use shadow flags when
 detaching split descriptors
Message-ID: <2026121102-dentist-germinate-16e8@gregkh>
References: <20261210134031.977578958@linuxfoundation.org>
 <20261210134040.633329701@linuxfoundation.org>
 <20261211073351.GA13118@francesco-nb>
 <60c5a716-a1c8-4982-9559-4f3ab671d5bf@kernel.org>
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
In-Reply-To: <60c5a716-a1c8-4982-9559-4f3ab671d5bf@kernel.org>

On Fri, Dec 11, 2026 at 11:02:22AM +0100, Matthieu Baerts wrote:
> Hi Francesco, Greg, Sasha,
> 
> On 11/12/2026 08:33, Francesco Dolcini wrote:
> > Hello Greg, Sasha,
> > 
> > On Thu, Dec 10, 2026 at 02:36:48PM +0100, Greg Kroah-Hartman wrote:
> >> 6.18-stable review patch.  If anyone has any objections, please let me know.
> >>
> >> ------------------
> >>
> >> From: sungbyeongchan <tjdqudcks0424@naver.com>
> >>
> >> [ Upstream commit e498eb93f961db1a1dfdabd373500f0d4019c9a4 ]
> >>
> >> Split virtqueues save descriptor flags and next indexes in desc_extra
> >> before publishing descriptors to the device. The detach path uses the
> >> shadow next index, but decides whether to continue by rereading the NEXT
> >> flag from the shared descriptor.
> >>
> >> Use the shadow flags for the continuation decision as well. This keeps
> >> all detach metadata in the same driver-owned snapshot and avoids an
> >> unnecessary shared-ring read.
> >>
> >> Fixes: 72b5e8958738 ("virtio-ring: store DMA metadata in desc_extra for split virtqueue")
> >> Acked-by: Michael S. Tsirkin <mst@redhat.com>
> >> Assisted-by: LLM
> >> Signed-off-by: sungbyeongchan <tjdqudcks0424@naver.com>
> >> Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
> >> Message-ID: <20261008050423.32221-1-tjdqudcks0424@naver.com>
> >> Signed-off-by: Sasha Levin <sashal@kernel.org>
> > 
> > 
> > Please drop this one again, together with 334/588 and 335/588.
> > 
> > These are the same three patches that were dropped from 6.18.66 [1][2][3][4],
> > 6.18 still lacks 03f05c4eeb7b ("virtio_ring: determine descriptor flags
> > at one time").
> > 
> > 6.18.68-rc1 fails on all the TI AM62 boards that booted it in our CI,
> > same as 6.18.66-rc2.
> > The rpmsg channels with the R5F are never created and the boards end up
> > with hung tasks:
> > 
> > [   10.986704] virtio_rpmsg_bus virtio0: rpmsg host is online
> > [   20.508697] rtc-ds1307 0-0032: write error -110
> > [   21.532672] rtc-ds1307 0-0032: read error -110
> > ...
> > [  362.974700] wm8904 1-001a: ASoC error (-110): at snd_soc_component_update_bits() on wm8904.1-001a for register: [0x0000005a]
> > [  363.486709] INFO: task kworker/1:5:56 blocked for more than 120 seconds.
> > [  363.500351]       Not tainted 6.18.68-rc1-8.2-devel #1
> 
> Thank you for your email!
> 
> I confirm that these patches are still causing issues on my side as well:
> 
> https://github.com/multipath-tcp/mptcp_net-next/actions/runs/48677181741/job/149618243483#step:9:6310

Thanks, I'll go drop all of these.

greg k-h
