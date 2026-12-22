Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.104.111.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797943456;
	b=VqELINZSa2ZGHv9TIv3zA5lhMKwNm9+M18147GOUmiT52eiPaI3VTrD2MyLw1wPqhDsg
	 Js/3cPDLMO3tvhXSijtEDL16gL2iUvmkc2S59RKAUvDoc/rkokQwy6m1i1Chj3zroX1ZJ
	 r7ivQ7d+RisjyHf5OvWdrZPxhZdcil36Z8qt0zNfqCMScBFrDS/njxLmoZaXpEtgWb+3z
	 hqCVuSMhlKFUEMVyPNnSSQVmxS0FT4C5xLF2S6LjV0vuhWPySMtipXg1+buUF398s3+f1
	 KIdp9+h8NQRpKT8xUWHjpZvA0U1h80MINFmZ8BCKv8n1t4Babgw7D0j4C+iLinOQd2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797943456;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:In-Reply-To:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding;
	bh=Dgpee6UCc3OJMMVwE+3uA8QbP7hs0OBE3PFgAURW+do=;
	b=RFVe6igmwffhSCd5Er/FHhUK25XxoEYLddJ7vixiLPBs+Z833wpIzXvdgxxR8zDu2FBx
	 eNwBkzDgSX7hIgDIIau6ED1CWuH/ZjU2lwWBpeU8cByHFphXOyD9w8BVrF//KhpJ2BupQ
	 I6hyf7MiQHNyUGiAUG5V5Gt0VyPpyRdURqK1NlbGAxIybyjwecReAdl5p9DmUKP0J7WWb
	 MnHXbQhBX3TEfc2wv/d3TlBPBkE/n3YbFCs0BixqGX77xQ4usKKwjrFBxIlvKdyUqT0HP
	 bHFpd5z8HoKbQLqJryxyhBqwNgMsPOkK9epTsRr3Au7w0pysmEJSr5tXnh/EUw8nx+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=toradex.com;
	spf=pass smtp.mailfrom=toradex.com;
	dkim=pass header.d=toradex.com header.i=@toradex.com header.a=rsa-sha256 header.s=toradex-com header.b=bEBryqu0;
	arc=none smtp.remote-ip=194.104.111.113
Received: from de-smtp-delivery-113.mimecast.com (de-smtp-delivery-113.mimecast.com [194.104.111.113])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AB16606A336
	for <patches@lists.linux.dev>; Tue, 22 Dec 2026 12:44:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AB16606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=toradex.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=toradex.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=toradex.com header.i=@toradex.com header.a=rsa-sha256 header.s=toradex-com header.b=bEBryqu0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=toradex.com; s=toradex-com;
	t=1797943447;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Dgpee6UCc3OJMMVwE+3uA8QbP7hs0OBE3PFgAURW+do=;
	b=bEBryqu0Hi4Xkj0OoX7QVGkEKNd1mfDbRm3i5eeO8o90dWQ4BoepBfqpKeWdgXBsN2KTDL
	2GBYdGwFeJUs7jExEuBbrBV4ccqPdlFGqUSHtylDEr4YEWcsFSxKwzE4DxcCflAa4jEgld
	c0ZX5dqE0dKZtIXiKXeudtf/h90jGaY=
Received: from ZR1P278CU001.outbound.protection.outlook.com
 (mail-switzerlandnorthazon11022093.outbound.protection.outlook.com
 [40.107.168.93]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 de-mta-70--L20OzNQN9OBdDR0Q7u67Q-1; Tue, 22 Dec 2026 12:44:01 +0000
X-MC-Unique: -L20OzNQN9OBdDR0Q7u67Q-1
X-Mimecast-MFC-AGG-ID: -L20OzNQN9OBdDR0Q7u67Q_1797943440
Received: from ZRAP278MB0495.CHEP278.PROD.OUTLOOK.COM (2603:10a6:910:2e::8) by
 GVAP278MB753384.CHEP278.PROD.OUTLOOK.COM (2603:10a6:710:106::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 12:43:58 +0000
Received: from ZRAP278MB0495.CHEP278.PROD.OUTLOOK.COM
 ([fe80::88:6821:13f5:a5b2]) by ZRAP278MB0495.CHEP278.PROD.OUTLOOK.COM
 ([fe80::88:6821:13f5:a5b2%3]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 12:43:58 +0000
Date: Tue, 22 Dec 2026 13:43:56 +0100
From: Francesco Dolcini <francesco.dolcini@toradex.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: stable@vger.kernel.org, patches@lists.linux.dev,
	linux-kernel@vger.kernel.org, torvalds@linux-foundation.org,
	akpm@linux-foundation.org, linux@roeck-us.net, shuah@kernel.org,
	patches@kernelci.org, lkft-triage@lists.linaro.org,
	pavel@nabladev.com, jonathanh@nvidia.com, f.fainelli@gmail.com,
	sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org,
	hargar@microsoft.com, broonie@kernel.org, achill@achill.org,
	sr@sladewatkins.com
Subject: Re: [PATCH 6.18 000/336] 6.18.71-rc1 review
Message-ID: <aypwjKxGZhG9s8kZ@francesco-nb>
References: <20261221155103.306125005@linuxfoundation.org>
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
X-ClientProxiedBy: ZR0P278CA0153.CHEP278.PROD.OUTLOOK.COM
 (2603:10a6:910:41::20) To ZRAP278MB0495.CHEP278.PROD.OUTLOOK.COM
 (2603:10a6:910:2e::8)
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: ZRAP278MB0495:EE_|GVAP278MB753384:EE_
X-MS-Office365-Filtering-Correlation-Id: 6e22844d-c50a-466d-6f0c-08df60293f31
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|23010399003|7416014|376014|366016|56012099006|18002099003|22082099003|10067099003|261026121527099003
X-Microsoft-Antispam-Message-Info: +mW+bR9qt0Ml2Oa6YDYO5F6lQBXA4a1MXsEWqo7+wh4Is1YApwxZq9yjc1xEnYjptAj7jb0ZfzdcVJsrFvi8u6CAJUNewo9b7ixMzoO/NqjuQFs4k6dh0fscq3vhfMAJlhOjOO0FytsN3nVOne0XAw75qLTamK+jxety6zvNNMQO8/OaAmNH8fmdqrRN2zX/fR8+A7tKiFI0Vv8piPUhgffm9YcYy6jGG9bT/daTzBuQibwXta5E+B33IfB//LSke6+hms6YHZtJv2x5LzxOzbckjUoqliiX4zy9/B4xs4WNjpqCj169fqeb2X5jyu9jKIEBxqUjdf+ULCgzt/Kn1t+nCj2Ge7I2BgXQA0wU1Hn0rr8D0pKVVsAgQDn3eyGBZVJDHVjMBB4fU02PowseuAJfTIVq5ZTBb07ilP2ZvbiMiog1n8imEkCqNWZeoavWOSAI2x+Pc8uRTo+rZPJ8I/ZeVOFjjw4WE9fFpPeTV+HU+883w8nmj2NpqRQ4i9bpnzyHs9oXfMO5JN1U1tt2EWVfK3cJJCjmq8gdbV0kU9YQW/tJ4ruQZxH9s3ho5ybF3AGPiAFOIEf3WjPw+eY8V2Ce29CetN1hApp8GjB1ZBApmb1o8CSNZgM+5qXveSxLfRhywFGeqLRiqucfuRktKfHYJoKsZ/LO2B33ZWcxSXc=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ZRAP278MB0495.CHEP278.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(7416014)(376014)(366016)(56012099006)(18002099003)(22082099003)(10067099003)(261026121527099003);DIR:OUT;SFP:1102
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?mOoIjOeHgh+XbUsTaGwfWsAmnr+QCzHCvjG7EnpP2Mn6sVpUa32N2aM6msS4?=
 =?us-ascii?Q?+pzqqDIEp9BzQZxzHw10LGJ6RN71btHuv6TRRpeiAN959KcGr74uLorD0oVs?=
 =?us-ascii?Q?KDH3wFOJUiIZyeS8Y9ltMQmGr3AyL20NVYKcmyTh0DByN4vpPW1fB1tBfQCp?=
 =?us-ascii?Q?GnkcCfrnDeUz1RkT/Od58TqiJW2iZXQTtT7Chrte+HoUKgqodHRC+zCEu5+V?=
 =?us-ascii?Q?zgw2qZl+r0aJf0jE3Nj8CYaG0E8rmeD8Rouqymr5h0BgCnXx/8BU6YLl7mQ3?=
 =?us-ascii?Q?wElM0aAynGVRvGC9d18p5nydQgY/L5778zZfJBj3peFdbBvZ7cPfdtNCm8zL?=
 =?us-ascii?Q?JdPsrs5ugq761AWEdnp30Gu0090DpAztGTL9Hg5Vxx1p6HFjgmFyXw4s1P16?=
 =?us-ascii?Q?k9cFU1Qj6+DPRM51Kb1iDs9Aj6vMyLjpAWRRBCLe+yKcL7g8Dv4qZNPkQQ3m?=
 =?us-ascii?Q?TfRIoOFrZ1ESHxyNNHNw3w+f3wXRGnc9KlN7VCQOKtetfEwxMVzYxG2s6bEG?=
 =?us-ascii?Q?czn1CAc2DflEBozBCfG48WBzVhCEcH9XtLSPZNVU44gBzPT7dXEWr1e6yyw6?=
 =?us-ascii?Q?xuG0HSlwX/UGTpJ2Mf7c/Dgg5uh37YnI6rpRpVPbX2tQVhV4lFL+dASfaH7N?=
 =?us-ascii?Q?ZElOeFL2zmSNEILA0soz7ShIvqVOPttEHQAjnThXDj3pXEdwU4pq0wXfeQak?=
 =?us-ascii?Q?qip35bVEgl6ExY0fAqC+2I4NOeUrKrElKiiHDWFO/GbCwt4eMdcOAtGrioNx?=
 =?us-ascii?Q?+AHJogv8sPV7viTjPPdDMyKAjTdPmt799UjIj7HbA2+RklbbHshprX+aj6vM?=
 =?us-ascii?Q?muJ5YYQD+IS2fkEvT4erQVdqA3c7lsy3WDPwzGjYGZH+5SJJ8YoJwsyC/C7P?=
 =?us-ascii?Q?7l/OMlsPEhuaYSdp1PWIfHzkq9pp7JGtApxszEE8IpbDXQIHnBOwxPkBCzaf?=
 =?us-ascii?Q?t5WcFCGxyIFH6JQoHQK6yD4theJuZjzoXyrhPBTCvrJwDs9m81u/AM/vV/kZ?=
 =?us-ascii?Q?tWK+m6nyfDz479jRsFrs4m7KmoK3ngwrUj8/GYwGlMRuVYEiWHRdyaRDqVr0?=
 =?us-ascii?Q?8qOmJ3QnT9penSqRZ8T1e3YifvtKUw1nXZQ5lV03UAwGpLOUq0xhXjk6WJXx?=
 =?us-ascii?Q?RwA15Aap3azKHFRPVkBAyLRMlL2nmeinNNnsGBVWw8ceyTD1pcn0QAIpg/mx?=
 =?us-ascii?Q?gwg2mpdWgQjErergjVrZpVfag99fgFCbNVDE/a2D2QW+pqKH5o6wTEKruVUr?=
 =?us-ascii?Q?u+ivq1+fNoFX1ilqz7ne7UaTlFr++D597Prqm+JFS9ye/f/A4aGkYhvjNOiW?=
 =?us-ascii?Q?l6zk1S/ZVQN3Yc2PUkFYEbhEbhq/ZMmzvIK1STeGrVp2Jbwpo9UDmypzwyr9?=
 =?us-ascii?Q?V9qIyEnKSK9xw5kGzeSEQMe4cc4cxNsaWMLXvr3kLngzLviY6rD/TVagPxh/?=
 =?us-ascii?Q?cxskHOfh9JnVw15LAjKWyuwNS2B2kbEkBt4tWI3DTGyTeXI3y3rHyvcTEUMh?=
 =?us-ascii?Q?KgDl6qWxMzItjzxquBeEx/vorR12N/D3U1h9q0HoGSgxCEuWA/K1/h6YL9Vm?=
 =?us-ascii?Q?uZpZj+/c9Tkk/c4TDNQhnCZqv8C1rPUmXNFqxYtAFOxPqd3Rhkif2hmpeC1u?=
 =?us-ascii?Q?DLPS5DLSep+iSvcdUg6LKxDbf0rvyCN8LAx4upWm3EFSUgmcrFpj99QNm4aZ?=
 =?us-ascii?Q?f3Z8KMYZBYDhiTjFeZtdTVrfzoiCoVy5NbkmcW0ClSqsYLhoo/oMbQtE5bq+?=
 =?us-ascii?Q?5MxHcdKApKnLAgRUwY9xij20nbaGMDQ=3D?=
X-Exchange-RoutingPolicyChecked: WrBEoahhtKFHbIWjIYKxB0QJDmQDRP6ZG6yRgoymPi9wqiq5slncn/Tn9KSp5tid/NP9y0zKWNSxwxcwn3l6VIiK2d3JYLDsj4zyq41FfXSYaZMG7uy7gbV1I7Dk2J6uUUTPPTn77cbOlyMMP1SjxekN9ZR9VX8uFhY5j9eNqsiZBW5JojAv7/EnAGMSZa9j3kE6SMM8XO81l9Hq9EvZfnjveUpOTU2YBHpj0WQXblqvwrcSfQyOXiJxzYQAQRaZv885Z46/PLlcENqFXGtI1QZzSiFIZU+Xp4Re6REh6qiB/tlm06bsQBnMtjByTIyk3KskNEXfEVourBPj/2rNBg==
X-OriginatorOrg: toradex.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6e22844d-c50a-466d-6f0c-08df60293f31
X-MS-Exchange-CrossTenant-AuthSource: ZRAP278MB0495.CHEP278.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 12:43:58.5935
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d9995866-0d9b-4251-8315-093f062abab4
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: rtn5pxssbqYkxVkGVfytJRuATPihASeYNgOZbgRTf4Y/i1qjtvXb3rD+zJqCuVD+cVkFk7ohegbqD0q2v7nnR6fsLDXpkt4G5/Bk1o+i5l8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVAP278MB753384
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: fhdDLOTbpUiXFD4kMh_CwRzkEMCiX9iSrQLO9GWHoXY_1797943440
X-Mimecast-Originator: toradex.com
Content-Type: text/plain; charset=WINDOWS-1252
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 04:49:01PM +0100, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.18.71 release.
> There are 336 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.

Tested-by: Francesco Dolcini <francesco.dolcini@toradex.com>

