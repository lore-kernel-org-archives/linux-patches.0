Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386618;
	b=QxGwtcpMmHjaJ4+KqQ/+IXRp9D9KcxrI0wyWF5UXMfF6i4ABiJD32njB6mCA5T4XIxt+
	 7FTSbTeQLUMvbPIaNXlPq/2hXnYbHbs2plniZghxI0IuDR6q8yWZVVQImXXwWTqpLeg2T
	 jQXV6CllnCoiyv7RzA9zotEXSJvQ7uDwWrXi/3NGT73TWu3WTIewXFsL2E1maRyLIj3NB
	 7Gl9asrSoKkgKmEQhsAIyols9+9RRzKb9mH+v1vMNK0XJ6IoWx3SsCBKgokCAbaaHsXww
	 ElaUODXCNinATAfswMt+EUzZ6uuAAWHfCBsL1WdyMNX4IwsjXMwwJmlus89qZn5eJgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386618;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dOk8qVvsv8u1xd93mPKOIQanWi/XN8CohovYm7t7zro=;
	b=n1UAhHW6BgA2e+hlKXVyVxKUPCC5vUo/X8LMJ63b2uSj43rU6a/u8YRlzctCjrkte+ZX
	 aQFSBmQak1ZrYyfNAz5uwsyh1rhFQ2B9FtVSHsfGIWDrG5Vlg/z/ZG0tz+R5FfVv5+A7u
	 Hdc/bfpshSeF84bLsnI+Yh6SWlKNo2+6/UHd7pyc9lbNgAV/Qad3HvezQk/EY5CaJpC3a
	 WgOkLUU9wKbxwt5+ee18peFdsR05yaz6SCwnwKDZ+7m4gTPRXwQOS3gkxclpo4SRLLlXU
	 /oKJ7Vx+X0UhG9W0q8sNaaqNgHJDIQtyO8OQ1Fhj6X5odKe1AJtubc25wa0gr1de+sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jhvMkrjy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 264A1606A32D;
	Fri,  4 Dec 2026 12:16:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jhvMkrjy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9877D1F0092C;
	Fri,  4 Dec 2026 12:16:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386618;
	bh=dOk8qVvsv8u1xd93mPKOIQanWi/XN8CohovYm7t7zro=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jhvMkrjyXOOcOGh+joF15ebNHqcMnMWtQtwUHxKRKpyDxnz3mtKYDdYQ60bu2y//E
	 nv/W9DLt6H5frS6dwO/euGKxbjrMPh4z4k9MFNu5flRZQmTYiaFeOODTYkVEU/kaoP
	 2MaBTb+UcrXcv0KFIdVdtRZosjXboa+SVSMsN4GQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Xuanqiang Luo <luoxuanqiang@kylinos.cn>,
	Jedrzej Jagielski <jedrzej.jagielski@intel.com>,
	Aleksandr Loktionov <aleksandr.loktionov@intel.com>,
	Tony Nguyen <anthony.l.nguyen@intel.com>,
	Jakub Kicinski <kuba@kernel.org>
Subject: [PATCH 6.6 1041/1167] iavf: fix ASQ command buffer leak on init failure
Date: Fri,  4 Dec 2026 19:07:48 +0900
Message-ID: <20261204100729.317345586@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Xuanqiang Luo <luoxuanqiang@kylinos.cn>

commit 2a1f106379a90ce7ac63f96a57c241a4cf20a983 upstream.

iavf_alloc_adminq_asq_ring() allocates cmd_buf before the remaining ASQ
resources. If iavf_alloc_asq_bufs() or iavf_config_asq_regs() fails, the
unwind path elides cmd_buf while freeing the other allocations.

The ASQ count is not set until initialization succeeds, so the shutdown
path cannot reclaim the buffer. Free cmd_buf in the common unwind path.

Fixes: d358aa9a7a2d ("i40evf: init code and hardware support")
Cc: stable@vger.kernel.org
Signed-off-by: Xuanqiang Luo <luoxuanqiang@kylinos.cn>
Reviewed-by: Jedrzej Jagielski <jedrzej.jagielski@intel.com>
Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Signed-off-by: Tony Nguyen <anthony.l.nguyen@intel.com>
Link: https://patch.msgid.link/20261113004602.129864-6-anthony.l.nguyen@intel.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/net/ethernet/intel/iavf/iavf_adminq.c |    1 +
 1 file changed, 1 insertion(+)

--- a/drivers/net/ethernet/intel/iavf/iavf_adminq.c
+++ b/drivers/net/ethernet/intel/iavf/iavf_adminq.c
@@ -81,6 +81,7 @@ static enum iavf_status iavf_alloc_admin
  **/
 static void iavf_free_adminq_asq(struct iavf_hw *hw)
 {
+	iavf_free_virt_mem(hw, &hw->aq.asq.cmd_buf);
 	iavf_free_dma_mem(hw, &hw->aq.asq.desc_buf);
 }
 


