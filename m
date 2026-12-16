Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442293;
	b=RoOVmv3S84uexfsNgyQ4XmYcn+Q9uscjqa+IJF5tAHLYMw7kkxaNCeMwfXXa8pbXBJ2z
	 VlxOEna2DxpBPK0b/S/V6WY7kbSOjcNOLJzhhG1UHfZ3squjHRgd4neveYIxzQyF/Ra+b
	 ONHYrp7hFLiH36WW1GfvUs+QH+IbsYDiuPzohENpTh7AgGRmjjHf5EGSkyjeGB/V2EmYJ
	 qk9NHvpzqwwXnzbqdxxLV4gND62AW2rjNm36Z86z9w9yrpHutOhc45ClNI2nJI9Til+m8
	 NPyfZvEGs0zfec8MOpTsNaDhVLw7F8vqtRmm/li/DanXiDUbEi6vbthsPQ2hPzM4IWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442293;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=rP/aS8B8ND6Z30+EH6Tk2NvdnCpSbk6JvfuyewbNtKw=;
	b=BVD/13oEDSWJ4smejaTroqStv/95BVsuRYNNuP7kt7GZEF60fAcmw6mavE1vrxBj7Hx7
	 NZzILRauyQZX6gWi34o+cnsggmAP4c8sd3oiPbh3tn3v6/m2Mg1q228P/I2JLC2mg4uMr
	 NbGlQzo63IuBzYN5BknB0NS4l2ikQ8dYpkVYcdOWi10oVSTeyxkCs3HhIhR3xb4de5j5E
	 ST3ULTT9eMnQYI771MGMqMbyZL36lAMW7awERY5W2UF2zoeB5NPEU+OxO+72gqDM8n0mp
	 1+dJudjhYTIAh5md4mRAWaa9Z5OHnztsiTxmK3pA4t0V14Rogiyy3oxysU3GIbqXFAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sSCIkhHT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CDA7606A31D;
	Wed, 16 Dec 2026 17:31:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sSCIkhHT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 630B71F00936;
	Wed, 16 Dec 2026 17:31:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442292;
	bh=rP/aS8B8ND6Z30+EH6Tk2NvdnCpSbk6JvfuyewbNtKw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=sSCIkhHT/E4THaI2wBTjaJyVWwYA470pObfARP4AFQtaKgZEVD75GHf+Jb3noA0z1
	 y/iPdM+lypzHb9n6bFVhW0lweqljB2aehX48QEaT6l9il7xgWdALcI3iYUvov7Ppmu
	 gP5skhYZOs5R0/47ycA5nFpWoOo2tUXxHgYb3f28=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Christian=20G=C3=B6ttsche?= <cgzones@googlemail.com>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Paul Moore <paul@paul-moore.com>
Subject: [PATCH 6.12 730/747] selinux: do not cache permissive grants after enabling enforcing mode
Date: Wed, 16 Dec 2026 15:53:20 +0100
Message-ID: <20261216145324.857591877@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Christian Göttsche <cgzones@googlemail.com>

commit 0d688f79f6753346ec04e2f2c5583e11a72f27d9 upstream.

In permissive mode avc_denied() allows a denied access and records the
grant in the AVC node via avc_update_node(AVC_CALLBACK_GRANT).  Enabling
enforcing mode relies on the subsequent avc_ss_reset() to flush such
grants.  The enforcing check and the node update are not atomic though:

  CPU A (permissive check)     CPU B (setenforce 1)  CPU C (same access)
  avc_denied()
    enforcing_enabled() false
                               enforcing_set(1)
                               avc_flush()
                                                     cache miss,
                                                     avc_insert()
    avc_update_node(GRANT)
      finds the new node

Toggling enforcing mode does not change the policy seqno, so the node
inserted by CPU C has the same seqno as the decision CPU A checked, and
the seqno check in avc_update_node() does not catch it.  The grant then
stays cached in enforcing mode, and subsequent checks allow the access
without a denial until the node is flushed or reclaimed.  The same
applies to extended permission grants.

Recheck the enforcing mode under the bucket lock before applying a
grant, unless the domain is permissive.  avc_flush() takes every bucket
lock after enforcing_set(), so an update that takes the lock after the
flush of its bucket observes enforcing mode, while any grant applied
before is removed by the flush.  The current access is still allowed,
as it was checked before the switch; only the grant is not cached.

Cc: stable@vger.kernel.org
Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Christian Göttsche <cgzones@googlemail.com>
Acked-by: Stephen Smalley <stephen.smalley.work@gmail.com>
Signed-off-by: Paul Moore <paul@paul-moore.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 security/selinux/avc.c |   13 +++++++++++++
 1 file changed, 13 insertions(+)

--- a/security/selinux/avc.c
+++ b/security/selinux/avc.c
@@ -863,6 +863,19 @@ static int avc_update_node(u32 event, u3
 	}
 
 	/*
+	 * A grant made in permissive mode must not be cached once enforcing
+	 * mode is enabled.  A concurrent switch to enforcing mode can flush
+	 * the node checked by avc_denied(), after which a new node with the
+	 * same seqno can be inserted.  avc_flush() takes every bucket lock
+	 * after enforcing_set(), so checking again under the lock suffices.
+	 */
+	if (event == AVC_CALLBACK_GRANT && enforcing_enabled() &&
+	    !(orig->ae.avd.flags & AVD_FLAGS_PERMISSIVE)) {
+		avc_node_kill(node);
+		goto out_unlock;
+	}
+
+	/*
 	 * Copy and replace original node.
 	 */
 


