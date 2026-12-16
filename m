Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438081;
	b=z1754K4XcOLrTlZ0RwWCaOe5mVy8y3hSruPaoEK1GydX1TWZqPbnubDg6iTrvHRqBmtW
	 9VFl00iwxjISfzMt2n+Fl1yOLG7T4EKySq0Cjior2P9MDBvUOJISTdFv2/ObyTs2fS/Gf
	 0y12yQ023M15/+DOXM1o4M3LjZ0naVrvZmgJLdQgo5QRU49j4yAB/oHLq3klE6VtaC1AT
	 DLBsd0uQTPC510fIpD34jsuWB4R8JcyiGqfJBcHnVXGlARVNKLgfmOB01hFcHEclH5kEG
	 HqRmdLKqkwYAuwqOMTEW1fwMde/RSqMatWKyZ6Hn31yUbElpq5O/d5J0f0V0Rgjy3wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438081;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cDKv/x2iYeaFq9NMVV9PYLdXoNtffEx3p/Pjg38XTh8=;
	b=0+2NmsD3P5NNfeLtwLORSNVayVCOwJ8eejMDF8olmSuR8GJhdtXJ5RAh731FpUM3KhAl
	 DycEuMx3TgfVRPw4NN8v3FIQ0SqpLn6Qxf1kUNAhbU1LkG6bZ2Q7/A9Xc5sekrnvf2ciu
	 oq2H9R+HVMq/R/fGncA6gSjyLqkHHyjzOARfmLecDKG55XHjDgsP3TwfVsYquGjAD3LNF
	 PRAlCOsA9Tk1TiKTDR3h8Al63OdYQucK5/tAl80Q0+PaJroemZqgIhy9Ztx5UwV/xlOTf
	 0Iz2vcKzWRPVVt8b2qJaBzkelJK7/HyDCZp0DFWybxkDU46epJiBnx6um2yz0e5Uvhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qKpe8NwI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94547606A320;
	Wed, 16 Dec 2026 16:21:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qKpe8NwI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EBE171F00936;
	Wed, 16 Dec 2026 16:21:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438081;
	bh=cDKv/x2iYeaFq9NMVV9PYLdXoNtffEx3p/Pjg38XTh8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qKpe8NwIHmrZ+D+oO69DIbAKmK2F5DJT9K2KtcYwWWIwK2vuL+NEMCM5Gx/AsvvIz
	 6YUjW24H0gd/LLrBhxXNGpcmgWIga80Qaoxw8KGMkEC7ZzQuNj6xL8mhMVCvxrDrm/
	 8XsjINEjkSMP0sNjGOB2X03uUENPwBk9uuF65bCc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Andrew Stellman <astellman@stellman-greene.com>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 214/986] nvmet: accept ANA group ID NVMET_MAX_ANAGRPS in configfs
Date: Wed, 16 Dec 2026 15:41:13 +0100
Message-ID: <20261216145334.592625120@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Andrew Stellman <astellman@stellman-greene.com>

[ Upstream commit f3c20e42ff5628b93ed0084154cf62082a2157b2 ]

nvmet_ns_ana_grpid_store() accepts an ANA group ID in the range
1..NVMET_MAX_ANAGRPS, and nvmet_ana_groups_make_group() accepts
2..NVMET_MAX_ANAGRPS (group 1 is the default group).  Both then pass the
ID through array_index_nospec() with NVMET_MAX_ANAGRPS as the size.
That helper treats the size as an exclusive upper bound, so the maximum
valid ID, 128, is rewritten to 0.

nvmet_ana_group_enabled[] is NVMET_MAX_ANAGRPS + 1 entries wide, so
index 128 is a valid slot, and the controller advertises ANAGRPMAX =
NVMET_MAX_ANAGRPS.  NVMe Base Specification 2.4, section 8.1.1
(Asymmetric Namespace Access Reporting), "ANA Groups", defines a valid
ANA Group Identifier as "a non-zero value that is less than or equal to
ANAGRPMAX".

There are two visible effects.  Writing 128 to a namespace's ana_grpid
succeeds but the namespace lands in the reserved group 0, which Identify
Namespace then reports.  Creating and removing ports/N/ana_groups/128
increments slot 0 on create but decrements slot 128 on release, leaving
nvmet_ana_group_enabled[128] at 0xffffffff, so every subsequent ANA log
page reports a group 128 with no namespaces in the Inaccessible state.

Use NVMET_MAX_ANAGRPS + 1 as the array_index_nospec() bound at both
sites, matching the array's actual size.  A namespace assigned to group
128 now follows the same path as any other group: its ANA state is
Inaccessible until ports/N/ana_groups/128 is created and configured,
where before it was placed in group 0, whose ana_state entry is never
set.  That entry stays 0, which isn't a valid ANA state, so
nvmet_check_ana_state() let I/O through.

Fixes: 20dc66f2d76b ("nvme: prevent potential spectre v1 gadget")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/nvme/target/configfs.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/nvme/target/configfs.c b/drivers/nvme/target/configfs.c
index 266444452a904..1b8e248b0b406 100644
--- a/drivers/nvme/target/configfs.c
+++ b/drivers/nvme/target/configfs.c
@@ -683,7 +683,7 @@ static ssize_t nvmet_ns_ana_grpid_store(struct config_item *item,
 
 	down_write(&nvmet_ana_sem);
 	oldgrpid = ns->anagrpid;
-	newgrpid = array_index_nospec(newgrpid, NVMET_MAX_ANAGRPS);
+	newgrpid = array_index_nospec(newgrpid, NVMET_MAX_ANAGRPS + 1);
 	nvmet_ana_group_enabled[newgrpid]++;
 	ns->anagrpid = newgrpid;
 	nvmet_ana_group_enabled[oldgrpid]--;
@@ -2029,7 +2029,7 @@ static struct config_group *nvmet_ana_groups_make_group(
 	grp->grpid = grpid;
 
 	down_write(&nvmet_ana_sem);
-	grpid = array_index_nospec(grpid, NVMET_MAX_ANAGRPS);
+	grpid = array_index_nospec(grpid, NVMET_MAX_ANAGRPS + 1);
 	nvmet_ana_group_enabled[grpid]++;
 	up_write(&nvmet_ana_sem);
 
-- 
2.53.0



