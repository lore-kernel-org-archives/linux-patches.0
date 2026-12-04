Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388104;
	b=alTj13QnltVobKTdqoOm92qgbx0Us1Fb1NLDId4x5pliRLZk2I+gJkyThGRPPKJzEStQ
	 Rf74AX9poc6RNpKoBdAGe25a2GaBf8PksDGEEQYUi9eZO1qqun4IaDaR+Sf/YwhtEAPwT
	 gn5M4RF0oVMASSRWN3CXIufItm8fRFNbjGHthg6eQOQFvJpq7SnVtJoAeHfDJ7ncRtqDo
	 bEktGRbeOVJ1u7Hhhg9tKq0xCJjyYvg8X8LCjMTMw/a1tWxcuWp+mauPjevh/THIXO39T
	 6g8u4rntGS+0E1gByuL+Qwj6BZ9kyyBFCDGPVZLbm4SLg5ieN5Xy6fNl92dHGrmeuCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388104;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=o6ImbnconjBOk+jar3gq0YNFQK5sSy1MaDXU3X1mOkA=;
	b=BkDnGFTTsMrsBqKvc2awFJ8NpB+83lkn6U6Jyvz2jHeRW91uW9xMasPV8gZNAJpzyl6s
	 W+PyR1D/ebqb0hhvGCsRN7ljeXc/e17OYetTv8GbBYZ8pJDP1hWbH2k2/sjEs35/zyYhv
	 CNoxNKTVpRHpVg8UAmmHZrSYoKWUZkhvS3fZouW1zgviC9Idi0D9XEYDbhIXXt4epoTYX
	 5oILFYxmRXDIaEvdHH56LuogqU8tjiWFuM0+gngcTjjNrrTROciAbj+v2lqPqk6r0d2DA
	 iOyd+01191uHv+CK7wKn+8SGLF8a/WEXwAiSmSCKKBOGalIZnwPiD4LINjf3ObRCebw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="KZ6W/8iy";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43F1B606A322;
	Fri,  4 Dec 2026 12:41:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KZ6W/8iy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 84E0B1F000C2;
	Fri,  4 Dec 2026 12:41:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388103;
	bh=o6ImbnconjBOk+jar3gq0YNFQK5sSy1MaDXU3X1mOkA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KZ6W/8iyp2Nf8ZoEiCgLaKOQqmkhZjlx75WbYG0uEJobdjwnoT8jtpORAODDKv/gZ
	 +sCsfC+iXRypZ2uUE9cOuzvX5kNH7LuPVmKDtdK1pCp9YLfpFOpABCaxwUXsVy7xh8
	 0Rente4iwFFMw++S9c74MAwJtJiYNDg9JTWfUBQc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ilya Maximets <i.maximets@ovn.org>,
	Sasha Levin <sashal@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Sridhar Samudrala <sridhar.samudrala@intel.com>,
	Kees Cook <kees@kernel.org>,
	Jean-Paul Sergent <jpsergent@gmail.com>
Subject: [PATCH 6.1 0484/1059] net: dst_metadata: fix memcmp overread in skb_metadata_dst_cmp
Date: Fri,  4 Dec 2026 19:00:15 +0900
Message-ID: <20261204100656.779038654@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Jean-Paul Sergent <jpsergent@gmail.com>

commit 74a7db839308dd7d1c3f72dd1e3299784df3affb upstream.

Commit 3fcece12bc1b6 ("net: store port/representator id in
metadata_dst") dropped the options_len equality check when converting
skb_metadata_dst_cmp() to a type switch, so the memcmp length is taken
from skb a alone.  When skb b carries fewer options than a, the
comparison reads past b's allocation.

Hit in practice with Cilium geneve GRO aggregation, comparing an skb
carrying 12 bytes of tunnel options against one carrying none:

  memcmp: detected buffer overflow: 108 byte read of buffer size 96
  WARNING: CPU: 0 PID: 15 at lib/string_helpers.c:1036 __fortify_report
   __fortify_panic+0x9/0x10
   skb_metadata_dst_cmp+0x11b/0x120
   dev_gro_receive+0x303/0x620
   gro_cell_poll+0x67/0xa0

Restore the check: unequal options_len means different metadata and no
aggregation; the memcmp only runs when both sides carry the same
options length.

Fixes: 3fcece12bc1b6 ("net: store port/representator id in metadata_dst")
Cc: stable@vger.kernel.org
Cc: Ilya Maximets <i.maximets@ovn.org>
Cc: Sasha Levin <sashal@kernel.org>
Cc: Jakub Kicinski <kuba@kernel.org>
Cc: "David S. Miller" <davem@davemloft.net>
Cc: Eric Dumazet <edumazet@kernel.org>
Cc: Paolo Abeni <pabeni@redhat.com>
Cc: Simon Horman <horms@kernel.org>
Cc: Sridhar Samudrala <sridhar.samudrala@intel.com>
Cc: Kees Cook <kees@kernel.org>
Signed-off-by: Jean-Paul Sergent <jpsergent@gmail.com>
Link: https://patch.msgid.link/20261109082410.206140-1-jpsergent@gmail.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 include/net/dst_metadata.h |    2 ++
 1 file changed, 2 insertions(+)

--- a/include/net/dst_metadata.h
+++ b/include/net/dst_metadata.h
@@ -114,6 +114,8 @@ static inline int skb_metadata_dst_cmp(c
 		return memcmp(&a->u.port_info, &b->u.port_info,
 			      sizeof(a->u.port_info));
 	case METADATA_IP_TUNNEL:
+		if (a->u.tun_info.options_len != b->u.tun_info.options_len)
+			return 1;
 		return memcmp(&a->u.tun_info, &b->u.tun_info,
 			      sizeof(a->u.tun_info) +
 					 a->u.tun_info.options_len);


