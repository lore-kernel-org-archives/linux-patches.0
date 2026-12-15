Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797327950;
	b=VLBwHsAnKEkGXy6gCeBRHWfg/eLGqb2bncIdtxfq+08U/qp5S8+YZae64+AV0Nj3oK2M
	 X78/MmVIcR7KE6NTx6iPG4c6EYOHoiF4mO/HlRvad18cjLTlwEluILYpnpvbIOBsRPL0p
	 VVECKPjckYWQBNadn7IWyKu59zX5sDYdNfrWagDrhLivoZ5IA82i+a4lDNRKMYhX1gUao
	 jBSeY1wdoUeBfzE40w5Pxzlkypy63QHON2dXMoN9F25p51dJc+r/4MQJBPK/cX1mceEpF
	 gPuwf3eqrxiXl12CFv56Wr08A07k2/O0Sve8ER01/anVTLkV2C0JXivvvuiSwizMdcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797327950;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=guaSoDkraC1u5lmtelu+mSdyjKxy1uXZ7WgUFjaTOSk=;
	b=HqwY+gE0sCraCfpegzD7fIDYfKW3fJrC4uFvhNfoysCipsLPBWtH/gHBubVzQ2GigpL0
	 XeMmZ+kSMaNqQ1r5+xphFN/ZG9d9oj9Ae38cMwbkak02mP26e3EY7sOLQMDEEJo9xMvAR
	 UpAb13AChKlLoEkNoVMOar3LNDuT0mn8bLVZRJjCRzWdtyi86gPZ/mkxFi/4QXxjookI+
	 KB08qndJee24rYUxa3+coWODWYa7pCWSIYN9wU7yBXUc8WT/SbEBh+aSjJiP/ZWXpVnBj
	 2Byp8epDO76PSCPp1xIeyvyv3+Yefn+bIVTAmfok54JXVJpHTPwW1WetSQNrim15Atw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LT5wfuik;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5AA0606A322;
	Tue, 15 Dec 2026 09:45:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5AA0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LT5wfuik
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797327950; x=1828863950;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=Dr9Njn/WZraFkVZxsM2Z8Y48xbRsD5U9Pk0wownUbx0=;
  b=LT5wfuikg52qgAaMbXBOqgcHorij6gy6W4PlzuR3Si2X3lVvQWji5Clb
   h5qZgk3yzvzd5fdmMscE4kg4D8PSsiEjCu0yfNi3BBvft0jCICBuwE7zO
   bAcEnlV451yExqnSR+W1LQ6nRs36BtwAKydWDSJk6lpDLi8tstMFOfsQn
   KH8WLFKKkI7n4krV9JIva5bAv0rK6PLeBKNm/166V6GVV9xIdJX0MYq9j
   rSxdt1rd5hdoj4T8KMlD1BNzSc85Ng/CFr0YEWvrbwvXhneHqUVmRm1Ik
   UIapj1lt39l+2zExJTrxEWu4hu6hlmuNDdmDoZVBn7bEJmXRcQut87BFT
   g==;
X-CSE-ConnectionGUID: H0OhbHrOShapIuw2m1wUhA==
X-CSE-MsgGUID: U2KIEHqaQv2L5vehpL/0Qg==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="1135726"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="1135726"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 01:45:49 -0800
X-CSE-ConnectionGUID: URIO+v75RjWeiZUkZrczzA==
X-CSE-MsgGUID: MZu4F63TTbeCD+kDII9b4w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="16885291"
Received: from unknown (HELO gnr-sp-2s-612) ([10.112.229.148])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 01:45:45 -0800
Date: Tue, 15 Dec 2026 17:45:36 +0800
From: Zhenzhong Duan <zhenzhong.duan@intel.com>
To: Jason Gunthorpe <jgg@ziepe.ca>
Cc: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	linux-coco@lists.linux.dev, Dan Williams <djbw@kernel.org>,
	Leon Romanovsky <leon@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Jonathan Cameron <jonathan.cameron@huawei.com>,
	Xu Yilun <yilun.xu@linux.intel.com>,
	Alexey Kardashevskiy <aik@amd.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Steven Price <steven.price@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Lukas Wunner <lukas@wunner.de>, Ashish Kalra <ashish.kalra@amd.com>,
	Tom Lendacky <thomas.lendacky@amd.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	driver-core@lists.linux.dev, linux-pci@vger.kernel.org,
	kvm@vger.kernel.org, patches@lists.linux.dev
Subject: Re: [PATCH v1 05/10] PCI/TSM: Add association locking helpers for
 evidence acceptance
Message-ID: <ayEMQDdNDVhzx6Tb@gnr-sp-2s-612>
References: <20261123083337.2731019-1-aneesh.kumar@kernel.org>
 <20261123083337.2731019-6-aneesh.kumar@kernel.org>
 <20261123153507.GH179082@ziepe.ca>
 <yq5ald6h9r1g.fsf@kernel.org>
 <20261125143644.GF246011@ziepe.ca>
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261125143644.GF246011@ziepe.ca>

On Wed, Nov 25, 2026 at 10:36:44AM -0400, Jason Gunthorpe wrote:
> On Wed, Nov 25, 2026 at 03:22:27PM +0530, Aneesh Kumar K.V wrote:
> 
> > > That cookie should be held in the attestation driver and when we get
> > > to acceptance it should be presented to confirm that nothing has been
> > > tampered with.
> > 
> > We already do something like this on lock, we track the cookie as part
> > of CCA and use that during accept. Sure if every architecture supports
> > this at firmware level we can abstract that to attestation layer. Yes
> > and this protect from hostile host.
> 
> Every arch has some solution, but the critical part is the cookie must
> be tied to and exposed into userspace.
> 
> start returns some cookie ID, and accept only works if that cookie is
> still the current session.
> 
> Since we have a uAPI that allows multiple userspace threads to open
> attestation this cookie prevents trouble if something else open/closes
> the session from userspace.
> 
> Doing it transparently in the kernel isn't protective enough, IMHO.
> 
> > But this patch is about keeping pdev->tsm stable in the guest. We need a
> > mechanism to associate a TSM with a pci_dev. Currently, the host uses
> > sysfs 'connect', while the guest uses sysfs 'lock'. It is not clear that
> > we were proposing to remove that mechanism.
> 
> Everything uses connect.
> 
> Once connected the attestation FD is created and its internal locking
> and disassociation scheme will prevent any issues with TSM hot remove.
> Basically when TSM is hot removed it unregisters attestation FD and it
> is attestation subsystem's problem to lock that, not TSM.
> 
> Once the viommu is created then the ref mechanism you build prevents
> TSM host remove while the viommu object exists.
> 
> Together these mechanisms should encompass the entire uAPI we see
> right now, so we shouldn't have or need yet another layer of locking.
> 
> It is why these sysfs's are looking more and more troubled since they
> are existing outside the natural object and locking model that is
> emerging here.
> 
> > Are you suggesting that the TSM association remain under sysfs control,
> > while IDE teardown and TDISP unlock become CTLV operations, and that
> > sysfs disconnect or unlock be prevented until the above CTLV operations
> > have completed?
> 
> That is roughly what I'm describing above, it should fall out
> naturally from building attestation subsytems lifecycle model
> correctly.

Hi Aneesh,
 
Our current TDX TSM guest series [1] is based on the TSM
version that Dan posted [2] some time ago. I’m wondering
whether it is the right time to switch to this series
(e.g. the newer CTLV-based TDISP flow) for our next posting.

Your series looks like a very promising base for us once Jason's
comments are addressed, and we would love to align with it.

We are wondering if you have a tentative plan or timeline for
sending the next version (v2) incorporating Jason's
suggestions on the SPDM/TSM flow?

[1] https://lore.kernel.org/all/20260924041032.1096569-1-zhenzhong.duan@intel.com/
[2] https://lore.kernel.org/linux-coco/20260705220819.2472765-1-djbw@kernel.org/

Thanks
Zhenzhong
