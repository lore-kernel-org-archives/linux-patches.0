Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910469;
	b=I9w2D+G2KXfbTo7N+gcuplOvMOaex9xMocgUU0cnTpsQ9sC4fxF164RWS9YzvlRxnGZN
	 W8YKqP21k1lLSE02uD6l1RyivBrLfgVY1JrqMRrl/fwNLDNtfeTch5EhL2LOosOSiPHUu
	 +wP17Q70ha4yQ9rkbWS6R4BdA61NwO3SLTUMP56b3sK7/8xjhpoDb4X4ma4Lz91lM8bXa
	 RpZW6W0Bb0e6kOFCB7sv9l7ulAE4I9utrlBSd7SyJ32ABUaNWmkHP8cc7/jRqtOL5g2bf
	 CRCVF8a6SFzX+J1Rfak+Nrre4/WGZyKUGFCdD0Vd6sw3gj6gFdf4cqZv2XsJpvKtHMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910469;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=d0khs3fcRV3nSWFA26+O65irhD4TONBYUBdJjo3BRcI=;
	b=RNvItUhAnpn4pwXP4l5KhSNhReZfkn2dKiPzDiVSSMnIItcPJyfoOa4Pn45K5AV1o2ph
	 fpoyKmpoFIvy+FWwntvxrPnMK0oePmks/BmNxssvagx+1YT7FPM35sQI+DdetfS5nGdoN
	 FAAYXKiGshmYAvsVMb8AUW4SkZPEinaF/kL1tprcBkQGevBsoxUQO70QWO/nTRnyZLXp9
	 n87yPaUtCZTFx0x9iip1a7sinp8dpuHRcClP+wKYZahr7fhE3yfKw8Nq8GnMTLgy8/uPO
	 RcRFzavVzqqzg7+v8NQJioUUDSFDbB4StzcmJaBjnbxH5yBFq/MY04Q/dWMUH8ICgGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HGRbMQv9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E5AF606A325;
	Thu, 10 Dec 2026 13:47:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HGRbMQv9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B607B1F00A07;
	Thu, 10 Dec 2026 13:47:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910469;
	bh=d0khs3fcRV3nSWFA26+O65irhD4TONBYUBdJjo3BRcI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HGRbMQv9iJds1O6movZDmxRAYftaWlxj7AlKsB/sQHY045dfAoLx/PbJ16IgX6B4D
	 7quFDsHj4/8efXPYXdpJhU5b/cOCDu7v+FaCGpQgMDsTaOkEx/8t5/tpR/MvjbvXQa
	 De07AvHLAxK/28LFxMYzbmamHMONYckiIHTvNwys=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Forest Huang <foresthuang3@gmail.com>,
	Serge Hallyn <serge@hallyn.com>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>
Subject: [PATCH 7.3 125/509] mount: dont let an empty mount namespace undo a chroot
Date: Thu, 10 Dec 2026 14:34:32 +0100
Message-ID: <20261210134026.681549339@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

From: Christian Brauner <brauner@kernel.org>

commit c58455f2c6583be779a92d4e041c598783c53dcd upstream.

CLONE_EMPTY_MNTNS resets root and pwd to the root of the new mount
namespace. For a chrooted caller that means leaving the chroot. setns()
requires CAP_SYS_CHROOT for that but here CAP_SYS_ADMIN was enough.

The new root is an empty nullfs so no files become reachable. But the
caller isn't chrooted anymore and can create user namespaces again. The
same goes for a task rooted in failfs.

Require CAP_SYS_CHROOT if the caller is chrooted.

Fixes: 9d4e752a24f7 ("namespace: allow creating empty mount namespaces")
Cc: stable@vger.kernel.org # v7.1+
Reported-by: Forest Huang <foresthuang3@gmail.com>
Closes: https://lore.kernel.org/CA+_=DuRsVXZuvxJuGBmLX-9=p-K9wa0k+4EW9F_hOJU_ATbCQQ@mail.gmail.com
Link: https://patch.msgid.link/20261201-work-mount-empty_mntns_chroot-v1-2-070c96c234bc@kernel.org
Reviewed-by: Serge Hallyn <serge@hallyn.com>
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/namespace.c |    9 +++++++++
 1 file changed, 9 insertions(+)

--- a/fs/namespace.c
+++ b/fs/namespace.c
@@ -4438,6 +4438,15 @@ struct mnt_namespace *copy_mnt_ns(u64 fl
 		return ns;
 	}
 
+	/*
+	 * An empty mount namespace resets root and pwd, which takes a
+	 * chrooted caller out of its chroot. Ask for CAP_SYS_CHROOT then,
+	 * like setns() does.
+	 */
+	if ((flags & CLONE_EMPTY_MNTNS) && current_chrooted() &&
+	    !ns_capable(user_ns, CAP_SYS_CHROOT))
+		return ERR_PTR(-EPERM);
+
 	old = ns->root;
 
 	new_ns = alloc_mnt_ns(user_ns, false);


