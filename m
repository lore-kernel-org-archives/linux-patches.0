Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386236;
	b=VCWFpnQW3NrApe/OfhQU8J0qj3cWOyHv/78+Uu9mMTGoSx28hVRqwFLwLauEY6dJBiSd
	 wqRAMkZbavndyVO6kSir85kkCYFCZfGtfkKpxbjOc5Hn1jUyh+miXbxgjEcfEX637WnLV
	 kx/7Tc/jtglPdcJPgmqMh647YugQWauu6GY8f2ciY38rHxZ4yy3wlSPWI/CQAZ4+UBYe/
	 c7M/uwoVOwo63cCqKJrdCam4VYLcWvG+bnqB8NBCNZWE04Ee9xGWDKFYPiJW5TnC+Rol5
	 oQjKsrJfvPYR66HPBnArJ8TfnkF9vqo2hRFb08GH5s5wzyLWukA800Js89/igQ2GPsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386236;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NCJEjTty70OG41aLpwbDDXiE/ED8LAVUwuwIxYNtta0=;
	b=aGMtD5RQqgimILpflsHMo7Wfdx4Bkf5EDq3Z4k8hJjELtu1Gj1HcKbxddPjlUgkIZc1I
	 H2QoALG6x3kw5ssCQNwQG9l9UmNjmsYXym9vk2l95gK3B7toKMbWT5aNOqIxU9Xhkmk55
	 Swr7vlv5rE0ZdsYglB1t0HBupvT0God0aLuYmMAXrj6GRRBiX8NjI4s46hnG/hzZoYPlN
	 VXTfoAVP1DL+Uvv/zdsd35Kj6M7uWWRaVmQB51cjyx8Bt+ySB3U9GZ8e+lC3PvSl2UNR7
	 QNs09kYc83BZJ3woj734uotM42Lw1X6P0jUrdXgeIMVq+9ccQhTPm91SE34mnUk/l2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=myKUwshj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40152606A336;
	Fri,  4 Dec 2026 12:10:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=myKUwshj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 682961F00A11;
	Fri,  4 Dec 2026 12:10:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386235;
	bh=NCJEjTty70OG41aLpwbDDXiE/ED8LAVUwuwIxYNtta0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=myKUwshjDvoxXmI9Smbjba2EvWPFUihsFfW6KEZ1WU6Fmi1mpLvfJAasPl6KPh0+9
	 ej4HtmYZ2Ng8IT0+87AK6rvMkGkQA1uYSdM5rpRz7+GNNEvFsBIWRP5PvAFyAEpjoA
	 WgD1CUrRCtdfrEma5s2tPb6/Mv1+Kf+DhEN+PL64=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0880/1167] s390/cert_store: Fix max_vcxe_length output in pr_dbf_vcssb()
Date: Fri,  4 Dec 2026 19:05:07 +0900
Message-ID: <20261204100725.087308641@linuxfoundation.org>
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

From: Heiko Carstens <hca@linux.ibm.com>

[ Upstream commit 9d263bd8ddc31c9c3ebe3612df575d70848f5772 ]

Print the correct value for max_vcxe_length.

Fixes: 8cf57d7217c3 ("s390: add support for user-defined certificates")
Acked-by: Alexander Gordeev <agordeev@linux.ibm.com>
Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
Signed-off-by: Alexander Gordeev <agordeev@linux.ibm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/s390/kernel/cert_store.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/s390/kernel/cert_store.c b/arch/s390/kernel/cert_store.c
index 44e7900193ed4..71a840a18ab2e 100644
--- a/arch/s390/kernel/cert_store.c
+++ b/arch/s390/kernel/cert_store.c
@@ -223,7 +223,7 @@ static void pr_dbf_vcssb(const struct vcssb *s)
 	pr_dbf_msg("total_vc_index_count: %u", s->total_vc_index_count);
 	pr_dbf_msg("max_vc_index_count: %u", s->max_vc_index_count);
 	pr_dbf_msg("max_vce_length: %u", s->max_vce_length);
-	pr_dbf_msg("max_vcxe_length: %u", s->max_vce_length);
+	pr_dbf_msg("max_vcxe_length: %u", s->max_vcxe_length);
 	pr_dbf_msg("max_single_vcb_length: %u", s->max_single_vcb_length);
 	pr_dbf_msg("total_vcb_length: %u", s->total_vcb_length);
 	pr_dbf_msg("max_single_vcxb_length: %u", s->max_single_vcxb_length);
-- 
2.53.0



