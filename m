Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389902;
	b=iY6q3ocoJN+2C9IQWMn0URBms5cp2hnyDq3h5TqpSqedQ50kL3LsSMnNKkROs22AHvJt
	 Jsb4zZfAz0RJ0K/QN39q6SROiYU1pXhYp50Llv07e3HvjKOJ4YrA3fkQysxENxSHw3zg2
	 fKFLgwpoWFFV09pmKBev8rYkgXH1JfNIj2OVQ4oqRWTwBmEerv4aBKgl3WEBcxf6Yb6df
	 Gm34jJAX2BYchTmiYYnWTxOpiIyTfqXzINj/VxlprCRhX9wD1L3nEDjJ+HPxSWQA50QH+
	 B0Xw9+ipYxppbj2hsBxBQrVgAtUI1cRYOPMxMpFlP2qumphvVpry4O+4QsPHUVCOT6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389902;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Qnxw1PHUi1qGeMBhqQliLhCMOlmWo/GRqlrHBmwMmw0=;
	b=DUvXfx1p2ZJU5/N+tI7gVNK/ryC1CKM2WrVxohcBEQiJYnML/Ddp9tPI51qLLeTZRviJ
	 +ZkjwUn5nbauZbfHUncJ/6N9wJvRfZlulFj3SDNAwsGWaopIf4+aFPezYQWGLgoJ4k5Gc
	 HM0N8UllbJ5pJMpkaU6Bk5CQAs9fOHkzurNaOYoqRRAEdG9K5bTk0M4bfYRSGiVG3Rrdt
	 YcQpKOCdRG2Ja9op+khMVDj40lT7V16AWqLgN/FN1UnI8sWltAgnzd0QtIwggJmZXm1Fb
	 dShQXZtpXA3DhjlhFs6iGgO76/gOQmgqrgaQUWSc9G0r06w9Ktv0PXn5pS+ws7m8tzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LqRYMw+D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C2F1606A322;
	Fri,  4 Dec 2026 13:11:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LqRYMw+D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A00E91F00897;
	Fri,  4 Dec 2026 13:11:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389902;
	bh=Qnxw1PHUi1qGeMBhqQliLhCMOlmWo/GRqlrHBmwMmw0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LqRYMw+DTOZrGlSy4uE0IIuHWJDV6iNuLTP6tGmXRQk82S2IM4w0g+E/EjtJpfIgl
	 i5VIn35cf219vb4e450EV9TAd8DEdbbD+r6fwDPTje546pvvx91NOwyHQmSivfw/VT
	 SIBpOVVLdLKnFbtVVe+b03/bgczZgI1dWrwXT2PQ=
Date: Fri, 4 Dec 2026 22:11:08 +0900
From: Greg KH <gregkh@linuxfoundation.org>
To: Thomas Zeitlhofer <thomas.zeitlhofer+lkml@ze-it.at>
Cc: luiz.von.dentz@intel.com, patches@lists.linux.dev, sashal@kernel.org,
	stable@vger.kernel.org, zijun.hu@oss.qualcomm.com
Subject: Re: [PATCH 7.3 0291/1005] Bluetooth: hci_conn: Fix SCO/eSCO
 Transport_Unit_Size for HCI data path
Message-ID: <2026120441-autograph-licorice-229c@gregkh>
References: <20261125143828.554045091@linuxfoundation.org>
 <axFfOf7RbS51mN8S@x1.ze-it.at>
 <2026120426-presume-haven-a398@gregkh>
 <axKnnzy2ii8qTaFQ@x1.ze-it.at>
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
In-Reply-To: <axKnnzy2ii8qTaFQ@x1.ze-it.at>

On Fri, Dec 04, 2026 at 12:44:31PM +0100, Thomas Zeitlhofer wrote:
> Hello Greg,
> 
> On Fri, Dec 04, 2026 at 04:37:38AM +0100, Greg KH wrote:
> > On Thu, Dec 03, 2026 at 01:58:59PM +0100, Thomas Zeitlhofer wrote:
> > > Hello,
> > > 
> > > this patch breaks the HSP/HFP profiles (regardless of MSBC or CVSD) for
> > > Bluetooth headsets, at least with "8087:0a2b Intel Corp. Bluetooth
> > > wireless interface".
> > > 
> > > A2DP works, but selecting HSP/HFP blocks audio completely, i.e. no audio
> > > input/output from/to the headset. There is no related dmesg output, but
> > > pipewire and wireplumber log:
> > > 
> > > wireplumber: pw.node: (bluez_input_internal.XX_XX_XX_XX_XX_XX.0-67) suspended -> error (Received error event)
> > > wireplumber: pw.node: (bluez_output.XX_XX_XX_XX_XX_XX.1-68) running -> error (Received error event)
> > > wireplumber: spa.bluez5: Failure in Bluetooth audio transport /org/bluez/hci0/dev_XX_XX_XX_XX_XX_XX/fd39
> > > pipewire: pw.node: (bluez_input_internal.XX_XX_XX_XX_XX_XX.0-67) suspended -> error (Received error event)
> > > pipewire: pw.node: (bluez_output.XX_XX_XX_XX_XX_XX.1-68) running -> error (Received error event)
> > > 
> > > Reverting this patch in v7.3.7 restores the HSP/HFP functionality, i.e.
> > > input/output from/to the headset works as expected.
> > 
> > Does 7.4-rc5 also have this issue?
> 
> yes, same situation.

Great, we are bug compatible!

Please work with the developers to get it fixed in Linus's tree and then
we can backport it to the stable releases.

thanks,

greg k-h
