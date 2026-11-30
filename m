Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796019991;
	b=K6/QNZOsMY9yaIjcfNgJoWsTyBKTykWu2LO8GZXmAZWYpQokIHhkAVPKiZUJzuDIQqf9
	 FOsoI0HqumxhJHrgC1IRahw0R6wt5YrjkNLyC+iPg36Cos034QrKxQmSRbyAE24o6JsNh
	 jw+E3Y8mQJg4r+jSZHZx4UZZcvO0fgrvUNUp2xQg2D7MEFtn/wO2PvfAiqcYTN5ujFVzj
	 PjSTVPpriLRP9Gl18zCVlnjwbxkYju9MeRXWxvEVToiBQsvmNJPHH2CayhvZbc7bTlPYq
	 RR5uKY2ryWjgoThwKicZ7rryjWszcun+tA67hnkhb1rH0Hz8s2ER5gWijKtYNtz/xvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796019991;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ljnIr0B57BCYDGzDPzBVN8uFW7QhoQZjshbD3MxBv3k=;
	b=u8xvs58HXSD3yMWMm1Hg4G+q7RxNVAt2q6Kqwz3gFiOVbt3Ajh6CSzeytcmY6oBRfaHV
	 dx7sMRiVa5KbKQWzm5EZETLDSXe9H4I2IM4WDdEaM50DcjvGMQXZw6fiHZmdKhi6asDdN
	 I/3jjGunbdo+CXZ09XtonrR4gEllQ9vj1Sut+cKW92vz5+AR6DbbR9br1RqS9yZIk3fR0
	 ULbnKCj1BCsv54IMDnaumBlel7Wicl3nOUttx+Ty0ZxXwgayqVcov5/aV32at100dj9L6
	 7AVIt+uzXoYYqHjeva5PD0rVNfgvasfsJj6ssbG1kujYsFNlShRjry2a7644PR2pXMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Am6QJvcT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6D6D606A31C;
	Mon, 30 Nov 2026 06:26:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Am6QJvcT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F09301F00897;
	Mon, 30 Nov 2026 06:26:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796019991;
	bh=ljnIr0B57BCYDGzDPzBVN8uFW7QhoQZjshbD3MxBv3k=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Am6QJvcT7OxE7FoQ1fVt75V3E2O6sjlae6Ok9uKH2N0RElfzDoLquAp7nRu+UkXDC
	 EeRmmGsO7q9pdd96N8kiyvpZC+nT9SAZMO4VfiqLH4H6E90EJu51GAlR9kRXJkDkmp
	 BSZuscc/wPXdylxZd0Lz+P5YLZPSG/pPDfKDWVjk=
Date: Mon, 30 Nov 2026 07:26:28 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
Cc: stable@vger.kernel.org, Sasha Levin <sashal@kernel.org>,
	patches@lists.linux.dev, Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
	stable <stable@kernel.org>
Subject: Re: [PATCH 5.15 279/319] usb: dwc3: gadget: Recover from End
 Transfer timeout
Message-ID: <2026113018-imbecile-unwary-4b65@gregkh>
References: <20261126144006.732901931@linuxfoundation.org>
 <20261126144013.050584373@linuxfoundation.org>
 <f7384b28-c654-4b1c-89e1-fba6ec864843@oracle.com>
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
In-Reply-To: <f7384b28-c654-4b1c-89e1-fba6ec864843@oracle.com>

On Sun, Nov 29, 2026 at 12:51:45AM +0530, Harshit Mogalapalli wrote:
> Hi Greg/Sasha,
> 
> On 26/11/26 8:10 pm, Greg Kroah-Hartman wrote:
> > 5.15-stable review patch.  If anyone has any objections, please let me know.
> > 
> > ------------------
> > 
> > From: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
> > 
> > commit 61575534fb05d52d36979f38976ece74649f091a upstream.
> > 
> > If the End Transfer command times out, the endpoint resource is never
> > released and every subsequent Start Transfer to the endpoint fails with
> > "No Resource". Schedule an error recovery to reset the controller.
> > 
> > Signed-off-by: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
> > Cc: stable <stable@kernel.org>
> > Link: https://patch.msgid.link/7523e9a11303a33acd0b92a092fb0e8218d509d2.1792542945.git.Thinh.Nguyen@synopsys.com
> > Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
> > Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
> > ---
> >   drivers/usb/dwc3/gadget.c |    5 +++++
> >   1 file changed, 5 insertions(+)
> > 
> > --- a/drivers/usb/dwc3/gadget.c
> > +++ b/drivers/usb/dwc3/gadget.c
> > @@ -1670,6 +1670,8 @@ static int __dwc3_gadget_get_frame(struc
> >   	return DWC3_DSTS_SOFFN(reg);
> >   }
> > +static void dwc3_schedule_err_recovery(struct dwc3 *dwc);
> > +
> >   /**
> >    * __dwc3_stop_active_transfer - stop the current active transfer
> >    * @dep: isoc endpoint
> > @@ -1709,6 +1711,9 @@ static int __dwc3_stop_active_transfer(s
> >   		dev_err_ratelimited(dep->dwc->dev,
> >   				"end transfer failed: %d\n", ret);
> > +	if (ret == -ETIMEDOUT && dep->dwc->err_state == DWC3_ERR_NONE)
> > +		dwc3_schedule_err_recovery(dep->dwc);
> > +
> 
> I ran an AI-assisted backport review and verified a new
> duplicate-command route through End Transfer recovery in 5.15.227-rc2,
> 3bcb308853ed.
> 
> drivers/usb/dwc3/gadget.c, downstream 3bcb308853ed:
> 
>     if (ret == -ETIMEDOUT && dep->dwc->err_state == DWC3_ERR_NONE)
>             dwc3_schedule_err_recovery(dep->dwc);
> 
>     dep->resource_index = 0;
> 
>     if (!interrupt) {
>             if (!DWC3_IP_IS(DWC3) || DWC3_VER_IS_PRIOR(DWC3, 310A))
>                     mdelay(1);
>             dep->flags &= ~DWC3_EP_TRANSFER_STARTED;
>     } else if (!ret) {
>             dep->flags |= DWC3_EP_END_TRANSFER_PENDING;
>     }
> 
> Upstream 61575534fb05 tracks an interrupt-requesting timeout:
> 
>     dep->resource_index = 0;
> 
>     if (!interrupt || (ret && ret != -ETIMEDOUT))
>             dep->flags &= ~DWC3_EP_TRANSFER_STARTED;
>     else
>             dep->flags |= DWC3_EP_END_TRANSFER_PENDING;
> 
> On an IOC timeout, downstream leaves TRANSFER_STARTED set and
> END_TRANSFER_PENDING clear after zeroing resource_index. The newly
> scheduled recovery can reach soft-disconnect teardown before command
> completion; its stop guard then permits another End Transfer with index
> zero. The incorrect flags are old, but this timeout-triggered recovery
> route is new. Upstream already has af91c6322e63 ("usb: dwc3: gadget:
> Track a timed out End Transfer"), which makes the guard skip that
> outstanding command.
> 
> Should we take the prerequisite first ?

I'll just drop this patch now instead, thanks!

greg k-h
