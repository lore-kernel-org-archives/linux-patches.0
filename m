Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796356441;
	b=Lwauq7awcCUbcD6wP7JlzCsTQDVg1tWUQUxaUEAwqNJEql6HTtGk+o2IdQNPZTjorQbc
	 t2SSgccAsPXOinPX4R/yE79LjrpDtZnPuD6iIuNJOKzwPPAul+A7k4MRsKmzm3RnSxv08
	 rpkDtaCCjgSBUiXNt41Drk01h6Npbi4qIC55nBw1seFpNlkv3hI47de1BseIN2MBtByoJ
	 3GAZTqIBWKLjS1QoJXPEm0TFAT3xTh4t8PHZkrZnkvdwFuHFZpf1hN4JJh3fwjzocc0Po
	 S8InVW6zi7dA5Za3VQ+S8XbMa2BpeXpH+pBfj41Xg0tObFdw6NDl4sGIp1rq3804jpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796356441;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=lAr7YRMkgwicKh28F+TQuYLa+uk7ZkrNQPohyk2pc9M=;
	b=eembdi0GdKAoM1pWdwQ1/0L54GCat2siyAMj9HyS2TvAwPvRX4hTrUKwhiGoVciBncvL
	 v6HVM1I/cF2Gm32j/TnKXcTpXFi8+YpjByj9oGUNWGnsyfseUcX7tcnm74zJeVIQeLsl8
	 FY2ksGzNR6mNlpdJAtXoiARGYN7aG62rFg5odblqlCnmJQ+9qjPhHQOVaQ8nikifDKugw
	 wWCUjN0PCPuOwckKvj8kEFLsELbVA6wTEba45vSHKItGZkcYipdBIKNdZZvmlmFsRZz4D
	 pzNrUYo7oTkLH9Kd9k0zuBF6nhNh/YEDsPIGTeEFBsVBROMkSWd/UUR6RhZ+C7T+5fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XvmIA7C1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 947D6606A334;
	Fri,  4 Dec 2026 03:54:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XvmIA7C1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 97AC41F00933;
	Fri,  4 Dec 2026 03:53:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796356441;
	bh=lAr7YRMkgwicKh28F+TQuYLa+uk7ZkrNQPohyk2pc9M=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XvmIA7C1Ha9Pd/9UGJeP1nRbRNAiiZPFT6qx4OKMDruXyQu4Lx/o7twl8tzC+WqOV
	 Z48+B5mNL8F8D4qaI6B8s1CBwrRem6RRmQOkW8enKrZb6CYTSOsAKVLq2HtUU/xEsE
	 hPGvUqSD90HLiwI4S/xLAuLJdfzJ2iiqrxIft1Jg=
Date: Fri, 4 Dec 2026 04:37:38 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Thomas Zeitlhofer <thomas.zeitlhofer+lkml@ze-it.at>
Cc: luiz.von.dentz@intel.com, patches@lists.linux.dev, sashal@kernel.org,
	stable@vger.kernel.org, zijun.hu@oss.qualcomm.com
Subject: Re: [PATCH 7.3 0291/1005] Bluetooth: hci_conn: Fix SCO/eSCO
 Transport_Unit_Size for HCI data path
Message-ID: <2026120426-presume-haven-a398@gregkh>
References: <20261125143828.554045091@linuxfoundation.org>
 <axFfOf7RbS51mN8S@x1.ze-it.at>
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
In-Reply-To: <axFfOf7RbS51mN8S@x1.ze-it.at>

On Thu, Dec 03, 2026 at 01:58:59PM +0100, Thomas Zeitlhofer wrote:
> Hello,
> 
> this patch breaks the HSP/HFP profiles (regardless of MSBC or CVSD) for
> Bluetooth headsets, at least with "8087:0a2b Intel Corp. Bluetooth
> wireless interface".
> 
> A2DP works, but selecting HSP/HFP blocks audio completely, i.e. no audio
> input/output from/to the headset. There is no related dmesg output, but
> pipewire and wireplumber log:
> 
> wireplumber: pw.node: (bluez_input_internal.XX_XX_XX_XX_XX_XX.0-67) suspended -> error (Received error event)
> wireplumber: pw.node: (bluez_output.XX_XX_XX_XX_XX_XX.1-68) running -> error (Received error event)
> wireplumber: spa.bluez5: Failure in Bluetooth audio transport /org/bluez/hci0/dev_XX_XX_XX_XX_XX_XX/fd39
> pipewire: pw.node: (bluez_input_internal.XX_XX_XX_XX_XX_XX.0-67) suspended -> error (Received error event)
> pipewire: pw.node: (bluez_output.XX_XX_XX_XX_XX_XX.1-68) running -> error (Received error event)
> 
> Reverting this patch in v7.3.7 restores the HSP/HFP functionality, i.e.
> input/output from/to the headset works as expected.

Does 7.4-rc5 also have this issue?
