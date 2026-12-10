Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916457;
	b=pvY5W4JIKUvP6nZDFQ/ZHrLNhWFU3CtksGcug1mhy3W0c9kag4vC0KEAPvlzNowpCx6+
	 X+HLz3sdvoZJpZ1VbUvoMuvEQii9gHBds0OX4gvFDpM2oeVewy0bRfze8jrE1SIVfCYNA
	 ys/63GvawpURPzEenbP0EfXSRkNheg3BLl6PdhSHrf8en79uWXuRxEn64X9+DzS03yVeO
	 P2ESGLGIP7+3YuKsX57mRQ3WC5m8NPUBQIhbbEndPTWOzQ7Cb2ywOPridtXzjjLAVClRC
	 dUG5aTGZnkSv7SnjnPGAN3b+8lpv/C5ZigUAtcFh5BQxqWVhHgZOlPj5MGOYtSSy/jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916457;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZW7nmNnUVU7ESazUglE4dL+NmEwI+cENzQFNv3x7F6M=;
	b=iJAJPLx7TdKO7s9ElVjQRgGdmJnCcdnmqCZFlskKrldT08K5m6U63srZp2uLotMPtBYI
	 71t57FeCga7p0MQpZIVo9JugZxzELqUMynPWMZ1xC1I0mIed391imGypmrD5DeAiBDiMO
	 jdXUGrkPcHN3uwj6FGFsmPfuNk9/mZZyJJ2udDKbqfqLG2ILAplWV20lyNITw1QNbyX6O
	 VRq2nMygjYKJD2G7R2iIoqmAUhky2mvyB/uEYcukNzUQnLUEu64sGaW9/4F+XXC4/EOQL
	 2/ROvEGMjW0JB06L41CWffPKcBb7RvFHYk2IeeUegI0+1RfoVrk02KXje2J7Q4CXnog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BDLFSlBb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30833606A31A;
	Thu, 10 Dec 2026 15:27:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BDLFSlBb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F5451F0092B;
	Thu, 10 Dec 2026 15:27:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916457;
	bh=ZW7nmNnUVU7ESazUglE4dL+NmEwI+cENzQFNv3x7F6M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BDLFSlBbizqPAK+1hktD5EwHk+rV0HjL7ouL2HQXds5lypcN+3sEkCSR5lp34coAm
	 LURRc5xYJkBw0IrDJP5SDOvIQ2UwvzWufvXHg9QrggMzxM6rHNS4znU7WTpub68GdH
	 f+fO9QVk/OLeTxGeIadtNxFSi+VXzO7rRMo1aMSw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 381/502] bpf: Require CAP_PERFMON for the dump of all storages of sockets
Date: Thu, 10 Dec 2026 14:38:49 +0100
Message-ID: <20261210134033.264883246@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

From: Alexei Starovoitov <ast@kernel.org>

[ Upstream commit f9e4fda5eb350f4a310eb266cad83d55c14b3e1c ]

inet_diag dumps values of all sk_storage maps when the request names no
map. It takes CAP_BPF and no fd. These are data of other programs, and
tracing programs keep addresses and memory of the kernel there.

Ask for CAP_PERFMON. "ss --bpf-maps" needs it then. A request with fds of
maps works as before.

Fixes: 2c78ee898d8f ("bpf: Implement CAP_BPF")
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/20261125032938.670542-34-alexei.starovoitov@gmail.com
[ sashal: Placed the unchanged upstream check between the map-counting loop that validates attribute types and the kzalloc(struct_size(...)) call. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/core/bpf_sk_storage.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/net/core/bpf_sk_storage.c b/net/core/bpf_sk_storage.c
index e9759b4542abe..624256981265c 100644
--- a/net/core/bpf_sk_storage.c
+++ b/net/core/bpf_sk_storage.c
@@ -507,6 +507,10 @@ bpf_sk_storage_diag_alloc(const struct nlattr *nla_stgs)
 		}
 	}
 
+	/* It's a dump of all maps, see bpf_sk_storage_diag_put() */
+	if (!nr_maps && !perfmon_capable())
+		return ERR_PTR(-EPERM);
+
 	diag = kzalloc(struct_size(diag, maps, nr_maps), GFP_KERNEL);
 	if (!diag)
 		return ERR_PTR(-ENOMEM);
-- 
2.53.0



