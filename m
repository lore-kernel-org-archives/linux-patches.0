Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381042;
	b=dNdxKBAn45CET4EtwAHgKg+kXtW6WAyMIESvwopiYsPyP2xpefanN1GnUTlO3XrT7jr6
	 EJPQwnud5H3vnGon5OK3RO8oh+tm8cn7P+cO8vOwUVTW4Tz2q3NfnXyRUyy91VXUmiTdS
	 WxK5jtaeyb3IZ0MAoZEPyhLJ+gwPrwqIJ8IYt7KpOLJ7ZHrJcbJy8AVoG3+3vqZkB8tsA
	 rYOgzcBVrywV2FsXv8laOxwIa1FoVsBqGLyvHXQyZyN0RjlaHI+FQuXDj6IfFOCKacBq+
	 So9DAopdOOVu4y+tqt/pdZVXicG86uAv49Edz53gHb0NMLVqGvSRo1HvEgGPuYPXtwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381042;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+ah5Tgocmzjt51T1+r5VY40fXdRKfFHNos98raRu2ZQ=;
	b=eY6yDYNhJ4JbZB5YqshZllUCgnECco3CH5fShc5GM1v9VYswFPjN1At5y44jRH58fJGY
	 LBaA6HiuL0PQrSE5JTvN4948FDYa80vTtNgel7We82PlXZO9DdBhWNInIPv4762qYWYep
	 nRgVM38wcjJjWb0KI7a/8/pdq6nfcy767c3OhDlVOiSOzg9YKXBIb6Gw2L4Sbto6UKdUq
	 ojc6+yFDgo5yjF4e6l2wOpnOPdyBMxWmZw6DLLKsFuT6xS+IKShPaZ/0lWPtTqxgL9OU5
	 Pdr6T/qye3FIu3aLvw/q0V7VJkgGl1DozTeFCJvLiKSnloo6KEjNFF0cfCphWsmftlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nbOLaRPv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1A05606A322;
	Fri,  4 Dec 2026 10:44:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nbOLaRPv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 406FC1F00A14;
	Fri,  4 Dec 2026 10:44:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381042;
	bh=+ah5Tgocmzjt51T1+r5VY40fXdRKfFHNos98raRu2ZQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nbOLaRPvU9QIYoC44QqW6iTBsSfY0Wqe7o4yhNgzcMLMA1CX+PsxJX4uk3kOvdAK9
	 79IlVWQDSqftIVwdOrwgQOEqntf4KVNfiJzzD34HIlr4CdCJP9NcW0EzelaS2h9RE2
	 PzYVbE3xPIj5moTw5BtnVH20ydiaZGpDJJ2TNzXo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Xuanqiang Luo <luoxuanqiang@kylinos.cn>,
	Vadim Fedorenko <vadim.fedorenko@linux.dev>,
	Jacob Keller <jacob.e.keller@intel.com>,
	Rafal Romanowski <rafal.romanowski@intel.com>,
	Tony Nguyen <anthony.l.nguyen@intel.com>,
	Jakub Kicinski <kuba@kernel.org>
Subject: [PATCH 7.3 492/742] iavf: add missing PTP adjustment callbacks
Date: Fri,  4 Dec 2026 19:05:56 +0900
Message-ID: <20261204100648.207065016@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
User-Agent: quilt/0.69
X-stable: review
X-Patchwork-Hint: ignore
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Xuanqiang Luo <luoxuanqiang@kylinos.cn>

commit adbc4d0fff640541d7071421ac59dbd70da33b18 upstream.

The PTP hardware clock documentation requires drivers to implement all
callbacks and return -EOPNOTSUPP for unsupported features.

The iavf driver registers a PHC without adjtime or adjfine callbacks.
A userspace clock_adjtime(2) request reaches ptp_clock_adjtime(), where
ADJ_SETOFFSET calls adjtime and ADJ_FREQUENCY calls adjfine. The missing
callbacks can therefore cause a NULL dereference.

Provide both callbacks and return -EOPNOTSUPP for the unsupported
operations.

Fixes: d734223b2f0d ("iavf: add initial framework for registering PTP clock")
Link: https://docs.kernel.org/driver-api/ptp.html#writing-clock-drivers
Link: https://lore.kernel.org/all/20260826101004.100979-1-xuanqiang.luo@linux.dev/
Cc: stable@vger.kernel.org
Signed-off-by: Xuanqiang Luo <luoxuanqiang@kylinos.cn>
Reviewed-by: Vadim Fedorenko <vadim.fedorenko@linux.dev>
Acked-by: Jacob Keller <jacob.e.keller@intel.com>
Tested-by: Rafal Romanowski <rafal.romanowski@intel.com>
Signed-off-by: Tony Nguyen <anthony.l.nguyen@intel.com>
Link: https://patch.msgid.link/20261113004602.129864-7-anthony.l.nguyen@intel.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/net/ethernet/intel/iavf/iavf_ptp.c |   12 ++++++++++++
 1 file changed, 12 insertions(+)

--- a/drivers/net/ethernet/intel/iavf/iavf_ptp.c
+++ b/drivers/net/ethernet/intel/iavf/iavf_ptp.c
@@ -252,6 +252,16 @@ static int iavf_ptp_gettimex64(struct pt
 	return iavf_read_phc_indirect(adapter, ts, sts);
 }
 
+static int iavf_ptp_adjfine(struct ptp_clock_info *info, long scaled_ppm)
+{
+	return -EOPNOTSUPP;
+}
+
+static int iavf_ptp_adjtime(struct ptp_clock_info *info, s64 delta)
+{
+	return -EOPNOTSUPP;
+}
+
 static int iavf_ptp_settime64(struct ptp_clock_info *info,
 			      const struct timespec64 *ts)
 {
@@ -326,6 +336,8 @@ static int iavf_ptp_register_clock(struc
 		 KBUILD_MODNAME, dev_name(dev));
 	ptp_info->owner = THIS_MODULE;
 	ptp_info->gettimex64 = iavf_ptp_gettimex64;
+	ptp_info->adjfine = iavf_ptp_adjfine;
+	ptp_info->adjtime = iavf_ptp_adjtime;
 	ptp_info->settime64 = iavf_ptp_settime64;
 	ptp_info->do_aux_work = iavf_ptp_do_aux_work;
 


